#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_power.py —— 布线后网表的门级功能仿真 + SAIF 活动率标注功耗。

  python scripts/run_power.py                         # 基线主设计 syn/full（含 h=0.125 与 h=0.25 负载）
  python scripts/run_power.py --variant full_online   # 基线 online base-2
  python scripts/run_power.py --variant v2_direct_seed2
  python scripts/run_power.py --variant v2_online_nat
  python scripts/run_power.py --variant v2_full
"""
import argparse
import csv
import os
import re
import sys
import time

import numpy as np

from common import (RES_DIR, ROOT, SIM_DIR, SYN_DIR, TB_DIR, VIVADO_BIN, md_table, read_text, run_cmd, tool)
import gen_vectors as gv
import softmax_ref as ref

# workload -> (logical_mode, hcode, iters, N, distribution, frames, use_seed_lut, masked)
VARIANT_WORKLOADS = {
    "full": {
        "pla_n128":         (0, 1, 4, 128, "attn",    120, False, False),
        "pla_n8":           (0, 1, 4, 8,   "attn",    600, False, False),
        "pla_n256":         (0, 1, 4, 256, "attn",     60, False, False),
        "iexp_n128":        (1, 1, 4, 128, "attn",    120, False, False),
        "pla_n128_uniform": (0, 1, 4, 128, "uniform", 120, False, False),
        "pla_n128_h025":    (0, 2, 4, 128, "attn",    120, False, False),
        "pla_n128_h0125":   (0, 3, 4, 128, "attn",    120, False, False),
    },
    "full_online": {
        "online_n128":      (3, 0, 4, 128, "attn",    120, False, False),
    },
    "v2_direct_seed2": {
        "v2_dlut_n8":       (2, 3, 2, 8,   "attn",    600, True,  False),
        "v2_dlut_n8_it1":   (2, 3, 1, 8,   "attn",    600, True,  False),
        "v2_dlut_n49":      (2, 3, 2, 49,  "attn",    240, True,  False),
        "v2_dlut_n128":     (2, 3, 2, 128, "attn",    120, True,  False),
        "v2_dlut_n256":     (2, 3, 2, 256, "attn",     60, True,  False),
    },
    "v2_direct_mask": {
        "v2_dlut_mask128":  (2, 3, 2, 128, "attn",    120, True,  True),
    },
    "v2_online_nat": {
        "v2_nat_n8":        (4, 3, 2, 8,   "attn",    600, True,  False),
        "v2_nat_n49":       (4, 3, 2, 49,  "attn",    240, True,  False),
        "v2_nat_n128":      (4, 3, 2, 128, "attn",    120, True,  False),
        "v2_nat_n128_it1":  (4, 3, 1, 128, "attn",    120, True,  False),
        "v2_nat_n256":      (4, 3, 2, 256, "attn",     60, True,  False),
    },
    "v2_online_nat_mask": {
        "v2_nat_mask128":   (4, 3, 2, 128, "attn",    120, True,  True),
    },
    "v2_full": {
        "v2_full_dlut128":  (2, 3, 2, 128, "attn",    120, True,  False),
        "v2_full_nat128":   (4, 3, 2, 128, "attn",    120, True,  False),
    },
}


def log(msg):
    print("[power %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def saif_fresh(saif, netlist, dcp):
    if not os.path.exists(saif):
        return False
    ts = os.path.getmtime(saif)
    return ts >= os.path.getmtime(netlist) and ts >= os.path.getmtime(dcp)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--variant", default="full")
    ap.add_argument("--reuse-saif", action="store_true")
    a = ap.parse_args()
    variant = a.variant
    if variant not in VARIANT_WORKLOADS:
        sys.exit("unsupported variant: " + variant)
    workloads = VARIANT_WORKLOADS[variant]
    syn = os.path.join(SYN_DIR, variant)
    netlist = os.path.join(syn, "softmax_top_funcsim.v")
    dcp = os.path.join(syn, "post_route.dcp")
    if not (os.path.exists(netlist) and os.path.exists(dcp)):
        sys.exit("run 'python scripts/run_synth.py --only %s' first" % variant)
    wd = os.path.join(SIM_DIR, "gate_" + variant)
    os.makedirs(wd, exist_ok=True)
    glbl = os.path.join(os.path.dirname(VIVADO_BIN), "data", "verilog", "src", "glbl.v")

    reuse = a.reuse_saif
    rc = 0
    if not reuse:
        rc, _ = run_cmd([tool("xvlog"), "--nolog", "-d", "NETLIST", netlist, os.path.join(TB_DIR, "tb_softmax_top.v"), glbl],
                        wd, os.path.join(wd, "build_xvlog.log"))
    if rc == 0 and not reuse:
        rc, _ = run_cmd([tool("xelab"), "--nolog", "-timescale", "1ns/1ps", "-L", "unisims_ver", "-L", "secureip",
                         "-debug", "typical", "-s", "snap_gate", "tb_softmax_top", "glbl"],
                        wd, os.path.join(wd, "build_xelab.log"))
    if rc != 0:
        sys.exit("gate-level build failed, see sim/gate_%s/build_*.log" % variant)

    rows = []
    for name, (mode, hcode, iters, n, dist, frames, use_seed, masked) in workloads.items():
        rng = np.random.default_rng([gv.BASE_SEED, 555, n, mode])
        w = gv.StimWriter(os.path.join(wd, name + ".stim"), 0)
        for fi in range(frames):
            m = None
            if masked:
                # Causal decoder attention mask (triangle density + occasional all-masked row)
                cut = (fi % n) + 1
                m = np.zeros(n, dtype=np.int64)
                if fi % 20 != 19:
                    m[:cut] = 1
            w.add("power", ref.random_vector(rng, n, dist), mode, hcode, iters, 0, use_seed_lut=use_seed, mask=m)
        w.close()
        with open(os.path.join(wd, name + ".tcl"), "w", encoding="ascii", newline="\n") as f:
            f.write("open_saif %s.saif\n" % name)
            f.write("log_saif [get_objects -r /tb_softmax_top/dut/*]\n")
            f.write("run all\nclose_saif\nquit\n")
        saif = os.path.join(wd, name + ".saif")
        sim_log = os.path.join(wd, name + "_sim.log")
        if reuse:
            if not saif_fresh(saif, netlist, dcp):
                sys.exit("stale or missing %s; rerun without --reuse-saif" % saif)
            sec, rc = 0, 0
        else:
            if os.path.exists(sim_log):
                os.remove(sim_log)
            rc, sec = run_cmd([tool("xsim"), "snap_gate", "--nolog", "-tclbatch", name + ".tcl", "-onfinish", "stop",
                               "-testplusarg", "STIM=%s.stim" % name, "-testplusarg", "OUT=%s.out" % name],
                              wd, sim_log)
        txt = read_text(sim_log) if os.path.exists(sim_log) else ""
        gate_ok = (rc == 0) and bool(re.search(r"^RESULT: PASS", txt, re.M))
        m = re.search(r"^SUMMARY (.*)$", txt, re.M)
        log("%-18s gate-level sim %s (%s) %.0fs" % (name, "PASS" if gate_ok else "FAIL", m.group(1) if m else "", sec))
        rpt = os.path.join(wd, "power_%s.rpt" % name)
        if not gate_ok:
            rows.append(dict(workload=name, variant=variant, mode=ref.MODE_NAME[mode], hcode=hcode, iters=iters,
                             n=n, dist=dist, frames=frames, crit_ok=False, gate_sim="FAIL",
                             p_total_w="", p_dynamic_w="", p_static_w="", confidence="", saif_matched=""))
            continue
        if os.path.exists(rpt):
            os.remove(rpt)
        rc, sec = run_cmd([tool("vivado"), "-mode", "batch", "-nojournal", "-log", os.path.join(wd, name + "_vivado.log"),
                           "-source", os.path.join(ROOT, "scripts", "power_saif.tcl"),
                           "-tclargs", dcp, os.path.join(wd, name + ".saif"), rpt],
                          wd, os.path.join(wd, name + "_power_stdout.log"))
        p = read_text(rpt) if os.path.exists(rpt) else ""
        vl = read_text(os.path.join(wd, name + "_vivado.log")) if os.path.exists(os.path.join(wd, name + "_vivado.log")) else ""

        def grab(pat, text=p):
            mm = re.search(pat, text)
            return mm.group(1) if mm else ""
        crit_ok = not bool(re.search(r"^CRITICAL WARNING", vl, re.M))
        row = dict(workload=name, variant=variant, mode=ref.MODE_NAME[mode], hcode=hcode, iters=iters,
                   n=n, dist=dist, frames=frames, crit_ok=crit_ok,
                   gate_sim="PASS" if gate_ok else "FAIL",
                   p_total_w=grab(r"Total On-Chip Power \(W\)\s*\|\s*([\d.]+)"),
                   p_dynamic_w=grab(r"Dynamic \(W\)\s*\|\s*([\d.]+)"),
                   p_static_w=grab(r"Device Static \(W\)\s*\|\s*([\d.]+)"),
                   confidence=grab(r"Confidence Level\s*\|\s*(\w+)"),
                   saif_matched=grab(r"Design nets matched = (\d+ of \d+)", vl))
        rows.append(row)
        log("%-18s power total=%s W dynamic=%s W static=%s W confidence=%s [%s] (%.0fs)" %
            (name, row["p_total_w"], row["p_dynamic_w"], row["p_static_w"], row["confidence"], row["saif_matched"], sec))

    os.makedirs(RES_DIR, exist_ok=True)
    stem = "power_saif" if variant == "full" else "power_saif_" + variant
    with open(os.path.join(RES_DIR, stem + ".csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    md = ["# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 %s）\n" % variant,
          "布线后功能网表（syn/%s/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（200 MHz），"
          "经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。\n" % variant,
          md_table(["负载", "路线", "hcode", "iters", "N", "分布", "帧数", "网表仿真", "总功耗(W)", "动态(W)", "静态(W)", "置信度", "SAIF 匹配"],
                   [[r["workload"], r["mode"], r["hcode"], r["iters"], r["n"], r["dist"], r["frames"], r["gate_sim"],
                     r["p_total_w"], r["p_dynamic_w"], r["p_static_w"], r["confidence"], r["saif_matched"]] for r in rows])]
    with open(os.path.join(RES_DIR, stem + ".md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    ok = all(r["gate_sim"] == "PASS" and r["p_total_w"] and r.get("crit_ok", True) for r in rows)
    log("-> results/%s.md (%s)" % (stem, "OK" if ok else "INCOMPLETE"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
