#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_power.py —— 布线后网表的门级功能仿真 + SAIF 活动率标注功耗。

  python scripts/run_power.py                       # 主设计 syn/full
  python scripts/run_power.py --variant full_online # online 单 pass，输出 power_saif_full_online.*

流程（每个负载一次）：
  1) xsim 编译 syn/full/softmax_top_funcsim.v（write_verilog -mode funcsim，unisim 原语）
     + 自校验 TB（+define+NETLIST，无内部探针），背靠背帧激励；
  2) 仿真中 log_saif 记录 DUT 全部信号翻转 → <workload>.saif；TB 同时做 bit-exact 比对
     （即“布线后网表功能与 golden 一致”的门级验证）；
  3) Vivado 打开 post_route.dcp，read_saif 后 report_power → power_<workload>.rpt。
输出：results/power_saif.csv / .md，日志在 sim/gate_full/。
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

# workload name -> (mode, hcode, iters, N, distribution, frames)
WORKLOADS = {
    # hcode 1 = h=0.5（资料包默认，MAX 2.44 LSB，不是验收工作点）
    "pla_n128":  (0, 1, 4, 128, "attn", 120),
    "pla_n8":    (0, 1, 4, 8, "attn", 600),
    "pla_n256":  (0, 1, 4, 256, "attn", 60),
    "iexp_n128": (1, 1, 4, 128, "attn", 120),
    "pla_n128_uniform": (0, 1, 4, 128, "uniform", 120),
    # 验收工作点 h=0.25，与上面的 h=0.5 负载分开，避免把不达标配置的能耗写成推荐能效
    "pla_n128_h025": (0, 2, 4, 128, "attn", 120),
    # P0-1 升级后的验收工作点 h=0.125（cfg_h=3），与验收卡/功耗表对齐
    "pla_n128_h0125": (0, 3, 4, 128, "attn", 120),
}
ONLINE_WORKLOADS = {
    "online_n128": (3, 0, 4, 128, "attn", 120),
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
    workloads = ONLINE_WORKLOADS if variant == "full_online" else WORKLOADS
    if variant not in ("full", "full_online"):
        sys.exit("unsupported variant: " + variant)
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
    for name, (mode, hcode, iters, n, dist, frames) in workloads.items():
        rng = np.random.default_rng([gv.BASE_SEED, 555, n, mode])
        w = gv.StimWriter(os.path.join(wd, name + ".stim"), 0)
        for _ in range(frames):
            w.add("power", ref.random_vector(rng, n, dist), mode, hcode, iters, 0)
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
            sec = 0
            rc = 0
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
            log("%-18s skip power report because gate sim failed" % name)
            rows.append(dict(workload=name, mode=ref.MODE_NAME[mode], hcode=hcode, n=n, dist=dist, frames=frames,
                             crit_ok=False, gate_sim="FAIL", p_total_w="", p_dynamic_w="", p_static_w="",
                             confidence="", saif_matched=""))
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
        if rc != 0 or not os.path.exists(rpt):
            log("%-18s power report failed rc=%d" % (name, rc))
        crit_ok = not bool(re.search(r"^CRITICAL WARNING", vl, re.M))
        if not crit_ok:
            log("%-18s power vivado.log has CRITICAL WARNING" % name)
        row = dict(workload=name, mode=ref.MODE_NAME[mode], hcode=hcode, n=n, dist=dist, frames=frames,
                   crit_ok=crit_ok,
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
          "布线后功能网表（syn/%s/softmax_top_funcsim.v）在同一自校验 TB 下仿真（200 MHz，背靠背帧，iters=4），" % variant,
          "仿真翻转率经 read_saif 标注到布线后设计，再 report_power。",
          "“SAIF 匹配”取自 read_saif 的 Design nets matched，不是 report_power 里的网络总数；两者口径不同。",
          "PLA 的 hcode=1 是项目规格书默认 h=0.5（仅对照）；hcode=2 是 h=0.25；hcode=3 是升级后的验收工作点 h=0.125。online 负载 cfg_mode=3。",
          "这些数字是 Vivado 估算，不是上板实测。\n",
          md_table(["负载", "路线", "hcode", "N", "分布", "帧数", "网表仿真(bit-exact)", "总功耗(W)", "动态(W)", "静态(W)", "置信度", "SAIF 匹配"],
                   [[r["workload"], r["mode"], r["hcode"], r["n"], r["dist"], r["frames"], r["gate_sim"], r["p_total_w"],
                     r["p_dynamic_w"], r["p_static_w"], r["confidence"], r["saif_matched"]] for r in rows])]
    with open(os.path.join(RES_DIR, stem + ".md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    ok = all(r["gate_sim"] == "PASS" and r["p_total_w"] and r.get("crit_ok", True) for r in rows)
    log("-> results/%s.md  (%s)" % (stem, "OK" if ok else "INCOMPLETE"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
