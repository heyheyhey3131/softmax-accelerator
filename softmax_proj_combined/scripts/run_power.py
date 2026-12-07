#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_power.py —— 布线后网表的门级功能仿真 + SAIF 活动率标注功耗。

  python scripts/run_power.py                         # 基线主设计 syn/full（含 h=0.125 与 h=0.25 负载）
  python scripts/run_power.py --variant full_online   # 基线 online base-2
  python scripts/run_power.py --variant pla_h0p125    # 固化 PLA h=0.125（与 full/h=0.125 同负载）
  python scripts/run_power.py --variant v2_direct_seed2
  python scripts/run_power.py --variant v2_online_nat
  python scripts/run_power.py --variant v2_full
  python scripts/run_power.py --variant v2_direct_top1   # EN_TOP1=1 构建

每个负载的 latency / 背靠背帧周期取自**该负载自己的门级仿真日志**（CYC 行），连同由它算出的
吞吐、pJ/op、GOPS/W（总功耗与仅动态两种口径）一起写入 results/power_saif*.csv；
下游脚本不再按 (mode, iters, N) 去别的表里借周期。

前置条件：syn/<variant>/post_route.dcp 与 softmax_top_funcsim.v。*.dcp 被 .gitignore 忽略、不随仓库分发，
缺失时本脚本直接报错并给出重建步骤，不会沿用旧的 SAIF/功耗结果。

总门禁（任一不满足即以非零码退出）：门级仿真 xsim rc=0 且 RESULT: PASS、无 ERROR/MISMATCH 行；
功耗步骤 Vivado rc=0、日志无 ERROR 与 CRITICAL WARNING；SAIF 匹配网表数非空且匹配率 >= SAIF_MATCH_MIN；
总/动态/静态功耗三个字段均为正数且总 = 动态 + 静态（报告按 0.001 W 舍入，容差 0.002 W）；
功耗报告引用的活动文件就是本负载的 SAIF；置信度字段存在；帧周期可从日志解析且帧数相符。
"""
import argparse
import csv
import os
import re
import sys
import time

import numpy as np

from common import (RES_DIR, ROOT, SIM_DIR, SYN_DIR, TB_DIR, VIVADO_BIN, energy_metrics, log_tool_version, md_table,
                    read_csv, read_text, run_cmd, sha256_file, tool)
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
    "pla_h0p125": {
        "pla_h0p125_n128":  (0, 3, 4, 128, "attn",    120, False, False),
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
    "v2_direct_top1": {
        "v2_dlut_top1_n128": (2, 3, 2, 128, "attn",   120, True,  False),
    },
    "v2_online_nat_top1": {
        "v2_nat_top1_n128":  (4, 3, 2, 128, "attn",   120, True,  False),
    },
}
TOP1_VARIANTS = ("v2_direct_top1", "v2_online_nat_top1")     # netlists built with EN_TOP1=1
SAIF_MATCH_MIN = 0.95
POWER_SUM_TOL_W = 0.002
FIELDS = ["workload", "variant", "mode", "hcode", "iters", "n", "dist", "frames", "mask", "top1",
          "gate_sim", "gate_rc", "lat_min", "lat_max", "per_min", "per_max", "per_mean", "f_clk_mhz",
          "power_rc", "crit_ok", "saif_matched", "saif_match_ratio",
          "p_total_w", "p_dynamic_w", "p_static_w", "confidence",
          "melem_s", "pj_op_total", "gops_w_total", "pj_op_dyn", "gops_w_dyn",
          "vivado_ver", "vivado_build", "dcp_sha256", "netlist_sha256", "saif_sha256", "ok", "problems"]


def csv_stem(variant):
    return "power_saif" if variant == "full" else "power_saif_" + variant


def log(msg):
    print("[power %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def saif_fresh(saif, netlist, dcp):
    if not os.path.exists(saif):
        return False
    ts = os.path.getmtime(saif)
    return ts >= os.path.getmtime(netlist) and ts >= os.path.getmtime(dcp)


def fnum(v):
    try:
        return float(v)
    except (TypeError, ValueError):
        return None


def parse_gate_log(txt, frames):
    """Latency / frame period of one workload from its own gate-level log (exactly one CYC line)."""
    lines = re.findall(r"^CYC (.*)$", txt, re.M)
    if len(lines) != 1:
        return None
    d = {k: int(v) for k, v in (kv.split("=") for kv in lines[0].split())}
    if d.get("cnt") != frames or d.get("per_cnt") != frames - 1 or not d.get("per_min"):
        return None
    d["per_mean"] = d["per_sum"] / d["per_cnt"]
    return d


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--variant", default="full")
    ap.add_argument("--reuse-saif", action="store_true")
    a = ap.parse_args()
    variant = a.variant
    if variant not in VARIANT_WORKLOADS:
        sys.exit("unsupported variant: " + variant)
    workloads = VARIANT_WORKLOADS[variant]
    top1 = variant in TOP1_VARIANTS
    stem = csv_stem(variant)
    syn = os.path.join(SYN_DIR, variant)
    netlist = os.path.join(syn, "softmax_top_funcsim.v")
    dcp = os.path.join(syn, "post_route.dcp")
    if not (os.path.exists(netlist) and os.path.exists(dcp)):
        sys.exit("[power] syn/%s/post_route.dcp or softmax_top_funcsim.v is missing.\n"
                 "  Post-route checkpoints (*.dcp) are git-ignored and are not distributed with the repository,\n"
                 "  so after a plain clone they have to be rebuilt on this machine first:\n"
                 "      python scripts/run_synth.py --only %s      (or: python scripts/run_synth.py --all)\n"
                 "      python scripts/run_power.py --variant %s\n"
                 "  Nothing was simulated or annotated. results/%s.csv (if present) comes from an earlier build;\n"
                 "  it is not reused: make_tables.py / build_report.py reject it because the checkpoint hash it\n"
                 "  records cannot be matched against syn/%s/."
                 % (variant, variant, variant, stem, variant))
    wd = os.path.join(SIM_DIR, "gate_" + variant)
    os.makedirs(wd, exist_ok=True)
    glbl = os.path.join(os.path.dirname(VIVADO_BIN), "data", "verilog", "src", "glbl.v")
    dcp_sha, net_sha = sha256_file(dcp), sha256_file(netlist)
    kv = dict(line.strip().split("=", 1) for line in read_text(os.path.join(syn, "summary.txt")).splitlines()
              if "=" in line)
    f_clk = 1e9 / float(kv["period_ns"])

    reuse = a.reuse_saif
    if reuse:
        old = read_csv(os.path.join(RES_DIR, stem + ".csv"))
        if not old or any(r.get("dcp_sha256") != dcp_sha or r.get("netlist_sha256") != net_sha for r in old):
            sys.exit("[power] --reuse-saif refused: results/%s.csv was not produced from the current "
                     "syn/%s checkpoint/netlist; rerun without --reuse-saif" % (stem, variant))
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
            w.add("power", ref.random_vector(rng, n, dist), mode, hcode, iters, 0, use_seed_lut=use_seed, mask=m,
                  top1=top1)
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
            sec, gate_rc = 0, 0
        else:
            for stale in (sim_log, saif):
                if os.path.exists(stale):
                    os.remove(stale)
            # an EN_TOP1 netlist must also pass the TB's own strict top-1 check (+STRICT_TOP1)
            gate_rc, sec = run_cmd([tool("xsim"), "snap_gate", "--nolog", "-tclbatch", name + ".tcl", "-onfinish", "stop",
                                    "-testplusarg", "STIM=%s.stim" % name, "-testplusarg", "OUT=%s.out" % name] +
                                   (["-testplusarg", "STRICT_TOP1"] if top1 else []),
                                   wd, sim_log)
        txt = read_text(sim_log) if os.path.exists(sim_log) else ""
        problems = []
        gate_ok = (gate_rc == 0) and bool(re.search(r"^RESULT: PASS", txt, re.M)) \
            and not re.search(r"^(ERROR|MISMATCH)", txt, re.M)
        if not gate_ok:
            problems.append("gate-level simulation failed (rc=%d)" % gate_rc)
        cyc = parse_gate_log(txt, frames)
        if cyc is None:
            problems.append("no unique CYC line with %d frames in the gate-level log" % frames)
        m = re.search(r"^SUMMARY (.*)$", txt, re.M)
        log("%-18s gate-level sim %s (%s) %.0fs" % (name, "PASS" if gate_ok else "FAIL", m.group(1) if m else "", sec))
        row = dict(workload=name, variant=variant, mode=ref.MODE_NAME[mode], hcode=hcode, iters=iters,
                   n=n, dist=dist, frames=frames, mask=int(masked), top1=int(top1),
                   gate_sim="PASS" if gate_ok else "FAIL", gate_rc=gate_rc, f_clk_mhz="%g" % (f_clk / 1e6),
                   dcp_sha256=dcp_sha, netlist_sha256=net_sha)
        if cyc:
            row.update(lat_min=cyc["cyc_min"], lat_max=cyc["cyc_max"], per_min=cyc["per_min"], per_max=cyc["per_max"],
                       per_mean="%.6g" % cyc["per_mean"])
        rpt = os.path.join(wd, "power_%s.rpt" % name)
        vlog = os.path.join(wd, name + "_vivado.log")
        if gate_ok and cyc and os.path.exists(saif):
            # Vivado 2025.2 xsim writes Verilog escaped identifiers in SAIF as \\name\  which
            # Vivado 2025.2 read_saif fails to unescape (dropping generate-block & internal nets
            # from ~99% down to ~65%). Normalize \\ident\  -> ident before read_saif & hashing.
            if not reuse:
                raw_saif = read_text(saif)
                norm_saif = re.sub(r'\\\\([^ \r\n()]+)\\ ', lambda m: m.group(1).replace(r'\.', '.'), raw_saif)
                if norm_saif != raw_saif:
                    with open(saif, "w", encoding="utf-8", newline="\n") as sf:
                        sf.write(norm_saif)
            for stale in (rpt, vlog):
                if os.path.exists(stale):
                    os.remove(stale)
            power_rc, sec = run_cmd([tool("vivado"), "-mode", "batch", "-nojournal", "-log", vlog,
                                     "-source", os.path.join(ROOT, "scripts", "power_saif.tcl"),
                                     "-tclargs", dcp, saif, rpt],
                                    wd, os.path.join(wd, name + "_power_stdout.log"))
            p = read_text(rpt) if os.path.exists(rpt) else ""
            vl = read_text(vlog) if os.path.exists(vlog) else ""

            def grab(pat, text=p):
                mm = re.search(pat, text)
                return mm.group(1) if mm else ""
            row.update(power_rc=power_rc,
                       crit_ok=not bool(re.search(r"^(CRITICAL WARNING|ERROR)", vl, re.M)),
                       p_total_w=grab(r"Total On-Chip Power \(W\)\s*\|\s*([\d.]+)"),
                       p_dynamic_w=grab(r"Dynamic \(W\)\s*\|\s*([\d.]+)"),
                       p_static_w=grab(r"Device Static \(W\)\s*\|\s*([\d.]+)"),
                       confidence=grab(r"Confidence Level\s*\|\s*(\w+)"),
                       saif_matched=grab(r"Design nets matched = (\d+ of \d+)", vl),
                       saif_sha256=sha256_file(saif))
            row["vivado_ver"], row["vivado_build"] = log_tool_version(vlog)
            if power_rc != 0:
                problems.append("vivado report_power rc=%d" % power_rc)
            if not row["crit_ok"]:
                problems.append("ERROR / CRITICAL WARNING in %s" % os.path.basename(vlog))
            if row["vivado_ver"] is None:
                problems.append("no tool banner in %s" % os.path.basename(vlog))
            mm = re.match(r"(\d+) of (\d+)$", row["saif_matched"])
            ratio = (int(mm.group(1)) / int(mm.group(2))) if (mm and int(mm.group(2)) > 0) else 0.0
            row["saif_match_ratio"] = "%.4f" % ratio
            if not mm or int(mm.group(1)) == 0:
                problems.append("SAIF matched no design nets")
            elif ratio < SAIF_MATCH_MIN:
                problems.append("SAIF match ratio %.3f < %.2f" % (ratio, SAIF_MATCH_MIN))
            pt, pd, ps = fnum(row["p_total_w"]), fnum(row["p_dynamic_w"]), fnum(row["p_static_w"])
            if not (pt and pd and ps and pt > 0 and pd > 0 and ps > 0):
                problems.append("total / dynamic / static power field missing or not positive")
            elif abs(pt - (pd + ps)) > POWER_SUM_TOL_W:
                problems.append("total %.3f W != dynamic %.3f W + static %.3f W" % (pt, pd, ps))
            else:
                e = energy_metrics(n, cyc["per_mean"], pt, pd, f_clk)
                row.update(melem_s="%.6g" % e["melem_s"], pj_op_total="%.6g" % e["pj_op_total"],
                           gops_w_total="%.6g" % e["gops_w_total"], pj_op_dyn="%.6g" % e["pj_op_dyn"],
                           gops_w_dyn="%.6g" % e["gops_w_dyn"])
            if not row["confidence"]:
                problems.append("confidence level missing in the power report")
            act = grab(r"Simulation Activity File\s*\|\s*([^|]*?)\s*\|")
            if os.path.normcase(os.path.normpath(act)) != os.path.normcase(os.path.normpath(saif)):
                problems.append("power report was not annotated with %s" % os.path.basename(saif))
            log("%-18s power total=%s W dynamic=%s W static=%s W confidence=%s [%s] period=%s (%.0fs)" %
                (name, row["p_total_w"], row["p_dynamic_w"], row["p_static_w"], row["confidence"],
                 row["saif_matched"], row.get("per_mean", "?"), sec))
        elif gate_ok and cyc:
            problems.append("SAIF file was not written")
        row["ok"] = not problems
        row["problems"] = "; ".join(problems)
        if problems:
            log("%-18s REJECTED: %s" % (name, row["problems"]))
        rows.append(row)

    os.makedirs(RES_DIR, exist_ok=True)
    with open(os.path.join(RES_DIR, stem + ".csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=FIELDS, restval="")
        wr.writeheader()
        wr.writerows(rows)

    def show(r, k, spec="%.1f"):
        v = fnum(r.get(k))
        return "-" if v is None else spec % v
    md = ["# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 %s）\n" % variant,
          "布线后功能网表（syn/%s/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（%g MHz），"
          "经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。latency / 帧周期取自各负载自己的门级仿真日志，"
          "能效按该周期计算：`ops/s = f_clk × N × 4 / 帧周期`。\n" % (variant, f_clk / 1e6),
          md_table(["负载", "路线", "hcode", "iters", "N", "掩码", "分布", "帧数", "网表仿真", "latency(拍)", "帧周期(拍)",
                    "总功耗(W)", "动态(W)", "静态(W)", "pJ/op(总)", "GOPS/W(总)", "pJ/op(动态)", "GOPS/W(动态)",
                    "置信度", "SAIF 匹配", "门禁"],
                   [[r["workload"], r["mode"], r["hcode"], r["iters"], r["n"], "是" if r["mask"] else "否", r["dist"],
                     r["frames"], r["gate_sim"],
                     r.get("lat_min", "-") if r.get("lat_min") == r.get("lat_max") else "%s..%s" % (r.get("lat_min"), r.get("lat_max")),
                     r.get("per_min", "-") if r.get("per_min") == r.get("per_max") else "%s..%s" % (r.get("per_min"), r.get("per_max")),
                     r.get("p_total_w", ""), r.get("p_dynamic_w", ""), r.get("p_static_w", ""),
                     show(r, "pj_op_total"), show(r, "gops_w_total", "%.2f"), show(r, "pj_op_dyn"),
                     show(r, "gops_w_dyn", "%.2f"), r.get("confidence", ""), r.get("saif_matched", ""),
                     "OK" if r["ok"] else "REJECTED"] for r in rows])]
    with open(os.path.join(RES_DIR, stem + ".md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    ok = bool(rows) and all(r["ok"] for r in rows)
    log("-> results/%s.md (%s)" % (stem, "OK" if ok else "INCOMPLETE"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
