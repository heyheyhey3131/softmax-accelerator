#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
make_tables.py —— 由实测结果生成性能/能效/三级对比表与图（覆盖基线 + v2 升级路线 + EN_TOP1 构建）。

SAIF 能效口径：每个负载的帧周期取自它自己的门级仿真日志（run_power.py 写入 power_saif*.csv 的
per_min/per_max/per_mean 列），本脚本用该周期独立复算四个派生指标（pJ/op 与 GOPS/W，各分总功耗/仅动态），
并与 run_power.py 写入的值逐行核对；不再按 (mode, iters, N) 到 cycles.csv 借周期。
缺任何一个预期负载、任何一行门禁未过、或功耗结果记录的 DCP/网表哈希与当前 syn/ 不一致，都直接报错退出。
输出：results/perf_energy.md/.csv, saif_energy.csv, compare.md, metrics.json, modules.md；图 fig_resources / fig_compare。
"""
import csv
import json
import os
import re

from common import (FIG_DIR, FPGA_PART, F_CLK_HZ, OPS_PER_ELEM, RES_DIR, SYN_DIR, energy_metrics, md_table, read_csv,
                    read_text, setup_mpl)
from run_power import VARIANT_WORKLOADS, csv_stem

F_CLK = F_CLK_HZ
N_LIST = [8, 49, 64, 128, 256]

def _cpu_nominal_power(cpu_str):
    s = (cpu_str or "").lower()
    if "12700h" in s or "12900h" in s or "13700h" in s:
        return 45.0    # Intel ARK nominal Processor Base Power (45 W, assumption, NOT measured)
    return 28.0        # fallback nominal PBP assumption

PUBLISHED = [
    ["Electronics 2025 (Kim et al.)", "VU37P FPGA", "50 MHz", "22,654 LUT / 128 DSP / 4,345 FF（32 PE，含 LayerNorm，32 bit 通路）",
     "Softmax 7.6×CPU / 4.6×GPU", "<1% 分类精度损失（h≤4,N≥3）"],
    ["TEA-S 2023", "90 nm ASIC", "0.5 GHz", "3052.43 µm²", "487.51 Gps/(mm²·mW)", "<2%"],
    ["ITA 2023", "22 nm FDSOI 0.8 V", "—", "—", "16.9 TOPS/W；5.93 TOPS/mm²（整个注意力加速器）", "MAE 4.6e−3"],
    ["Softermax 2021", "7 nm FinFET", "—", "0.90× 面积", "2.35× 能效", "<0.5%"],
    ["ReHIT 2025", "TSMC 28 nm", "—", "—", "1.34 GOPS/W；3.97 GOPS/mm²（FP16/32/64）", "0.78 ULP"],
    ["APCCAS 2025", "ZCU104 FPGA", "—", "DSP −75% / LUT −43%", "—", "≤1.2%"],
    ["ScienceChina 2024", "—", "—", "Softmax 面积 −23.45%", "Softmax 功耗 −17.39%", "可忽略"],
]

CPU_IMPLS = (("fp32", "CPU A) FP32 numpy"),
             ("fixed_fp32", "CPU B) 两遍 PLA 定点算法的 FP32 复现(h=0.125, 4NR)"),
             ("golden_int", "CPU C) golden 整数(int64, PLA h=0.125, 4NR)"),
             ("v2_dlut_int", "CPU D) v2 直查 LUT+2NR(numpy int64)，与 v2_direct_seed2 同算法"),
             ("v2_nat_int", "CPU E) v2 自然底单遍 online+2NR(numpy int64)，与 v2_online_nat 同算法"),
             ("v2_nat_int_it1", "CPU F) v2 自然底单遍 online+1NR(numpy int64)，与 v2_online_nat 同算法"),
             ("c_fp32_o3", "CPU G) 原生 C (-O3) FP32 safe softmax"),
             ("c_dlut_o3", "CPU H) 原生 C (-O3) v2 直查 LUT+2NR（全行 bit-exact）"),
             ("c_nat_o3", "CPU I) 原生 C (-O3) v2 自然底单遍 online+2NR（全行 bit-exact）"),
             ("c_nat_it1_o3", "CPU J) 原生 C (-O3) v2 自然底单遍 online+1NR（全行 bit-exact）"))


def fnum(v, default=None):
    try:
        return float(v)
    except (TypeError, ValueError):
        return default


def hier_util(path):
    rows = []
    if not os.path.exists(path):
        return rows
    for line in read_text(path).splitlines():
        m = re.match(r"^\|(\s*)(\S+)\s*\|\s*(\S+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|"
                     r"\s*(\d+)\s*\|\s*(\d+)\s*\|\s*(\d+)\s*\|", line)
        if m:
            rows.append(dict(depth=len(m.group(1)) // 2, inst=m.group(2), module=m.group(3), lut=int(m.group(4)),
                             lut_logic=int(m.group(5)), lutram=int(m.group(6)), srl=int(m.group(7)),
                             ff=int(m.group(8)), dsp=int(m.group(11))))
    return rows


def load_all_saif(syn):
    """Every workload of run_power.VARIANT_WORKLOADS, validated; the derived metrics are recomputed
    here from (N, own frame period, watts) and must agree with what run_power.py stored."""
    saif = {}
    for variant, wls in VARIANT_WORKLOADS.items():
        path = os.path.join(RES_DIR, csv_stem(variant) + ".csv")
        if not os.path.exists(path):
            raise SystemExit("missing SAIF result %s: run `python scripts/run_power.py --variant %s`" % (path, variant))
        rows = {r["workload"]: r for r in read_csv(path)}
        sv = syn.get(variant)
        if not sv:
            raise SystemExit("variant %s is not in results/synth_summary.csv" % variant)
        for wl in wls:
            r = rows.get(wl)
            if r is None:
                raise SystemExit("workload %s is missing in %s" % (wl, path))
            if r.get("ok") != "True" or r.get("gate_sim") != "PASS":
                raise SystemExit("workload %s did not pass the run_power.py gate: %s" % (wl, r.get("problems")))
            if r.get("dcp_sha256") != sv.get("dcp_sha256") or r.get("netlist_sha256") != sv.get("netlist_sha256") \
                    or not r.get("dcp_sha256"):
                raise SystemExit("stale SAIF result: %s was not measured on the current syn/%s checkpoint "
                                 "(rerun run_synth.py / run_power.py for this variant)" % (wl, variant))
            n, per = int(r["n"]), float(r["per_mean"])
            e = energy_metrics(n, per, float(r["p_total_w"]), float(r["p_dynamic_w"]), float(r["f_clk_mhz"]) * 1e6)
            for k in ("melem_s", "pj_op_total", "gops_w_total", "pj_op_dyn", "gops_w_dyn"):
                if abs(e[k] - float(r[k])) > 1e-4 * abs(e[k]):
                    raise SystemExit("derived metric %s of %s does not reproduce (%.6g vs %s)" % (k, wl, e[k], r[k]))
            r["_e"] = e
            saif[wl] = r
    return saif


def main():
    plt = setup_mpl()
    os.makedirs(FIG_DIR, exist_ok=True)
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    cyc_t1 = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r
              for r in read_csv(os.path.join(RES_DIR, "cycles_top1.csv"))}
    full = syn.get("full")
    if not full or not cyc:
        raise SystemExit("need results/synth_summary.csv (full) and results/cycles.csv first")
    saif = load_all_saif(syn)
    cpu = {}
    p = os.path.join(RES_DIR, "cpu_baseline.json")
    if os.path.exists(p):
        with open(p, "r", encoding="utf-8") as f:
            cpu = json.load(f)

    part_label = full.get("part", FPGA_PART)
    cpu_power_w = _cpu_nominal_power(cpu.get("info", {}).get("cpu", ""))
    p_tot_full, p_dyn_full, p_sta_full = fnum(full["p_total_w"]), fnum(full["p_dynamic_w"]), fnum(full["p_static_w"])
    metrics = dict(part=part_label, f_clk_mhz=F_CLK / 1e6, ops_per_elem=OPS_PER_ELEM,
                   p_total_w=p_tot_full, p_dynamic_w=p_dyn_full, p_static_w=p_sta_full,
                   cpu_power_assumed_w=cpu_power_w, rows=[])

    # route_specs: (logical_mode, iters, route_label, syn_variant, saif_prefix, top1)
    route_specs = [
        (0, 4, "PLA(基线, 4NR)",        "full",            "pla",     0),
        (1, 4, "i-exp(基线, 4NR)",      "full",            "iexp",    0),
        (3, 4, "online base-2(4NR)",   "full_online",     "online",  0),
        (2, 2, "v2 直查 95-LUT(2NR)",  "v2_direct_seed2", "v2_dlut", 0),
        (2, 1, "v2 直查 95-LUT(1NR)",  "v2_direct_seed2", "v2_dlut", 0),
        (4, 2, "v2 自然底 Online(2NR)", "v2_online_nat",   "v2_nat",  0),
        (4, 1, "v2 自然底 Online(1NR)", "v2_online_nat",   "v2_nat",  0),
        (2, 2, "v2 直查 + 严格 top-1(2NR)",   "v2_direct_top1",     "v2_dlut_top1", 1),
        (4, 2, "v2 自然底 + 严格 top-1(2NR)", "v2_online_nat_top1", "v2_nat_top1",  1),
    ]

    rows = []
    for mode, iters, name, sv, spfx, top1 in route_specs:
        if sv not in syn:
            continue
        p_tot = fnum(syn[sv]["p_total_w"])
        p_dyn = fnum(syn[sv]["p_dynamic_w"])
        for n in N_LIST:
            c = (cyc_t1 if top1 else cyc).get((mode, iters, n))
            if not c:
                continue
            cycles, period = int(c["cyc_min"]), int(c["per_min"])
            if int(c["per_max"]) != period:
                raise SystemExit("frame period of %s N=%d is not constant in the regression (%s..%s)" %
                                 (name, n, c["per_min"], c["per_max"]))
            e = energy_metrics(n, period, p_tot, p_dyn, F_CLK)
            wl = "%s_n%d%s" % (spfx, n, "_it1" if iters == 1 else "")
            if mode == 0 and n == 128:
                wl = "pla_n128_h0125"
            s = saif.get(wl)
            if s is not None and not (int(s["per_min"]) == int(s["per_max"]) == period and int(s["lat_min"]) == cycles):
                raise SystemExit("gate-level period/latency of %s (%s/%s) differs from the RTL regression (%d/%d)" %
                                 (wl, s["lat_min"], s["per_min"], cycles, period))
            se = s["_e"] if s is not None else {}
            rows.append(dict(
                route=name, mode=mode, iters=iters, syn_variant=sv, top1=top1, n=n,
                cycles=cycles, period=period, us_per_vec=period / F_CLK * 1e6,
                melem_s=e["melem_s"], gops=e["gops"],
                pj_op_total=e["pj_op_total"], gops_w_total=e["gops_w_total"],
                pj_op_dyn=e["pj_op_dyn"], gops_w_dyn=e["gops_w_dyn"],
                nj_vec_total=p_tot * period / F_CLK * 1e9,
                saif_workload=(wl if s is not None else ""),
                p_saif_total=(fnum(s["p_total_w"]) if s is not None else None),
                p_saif_dyn=(fnum(s["p_dynamic_w"]) if s is not None else None),
                pj_op_saif_total=se.get("pj_op_total"), gops_w_saif_total=se.get("gops_w_total"),
                pj_op_saif_dyn=se.get("pj_op_dyn"), gops_w_saif_dyn=se.get("gops_w_dyn"),
            ))
    metrics["rows"] = rows
    with open(os.path.join(RES_DIR, "perf_energy.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    # one row per SAIF workload, every figure derived from that workload's own gate-level period
    saif_rows = []
    for wl, v in saif.items():
        e = v["_e"]
        saif_rows.append(dict(
            workload=wl, variant=v["variant"], mode=v["mode"], n=int(v["n"]), iters=int(v["iters"]),
            mask=int(v["mask"]), top1=int(v["top1"]), frames=int(v["frames"]),
            lat_min=int(v["lat_min"]), lat_max=int(v["lat_max"]), per_min=int(v["per_min"]), per_max=int(v["per_max"]),
            per_mean=float(v["per_mean"]), melem_s=e["melem_s"],
            p_total_w=v["p_total_w"], p_dynamic_w=v["p_dynamic_w"], p_static_w=v["p_static_w"],
            pj_op_total=e["pj_op_total"], gops_w_total=e["gops_w_total"],
            pj_op_dyn=e["pj_op_dyn"], gops_w_dyn=e["gops_w_dyn"],
            saif_matched=v["saif_matched"], confidence=v["confidence"], gate_sim=v["gate_sim"]))
    with open(os.path.join(RES_DIR, "saif_energy.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(saif_rows[0].keys()))
        wr.writeheader()
        wr.writerows(saif_rows)
    metrics["saif"] = saif_rows

    def span(lo, hi):
        return str(lo) if lo == hi else "%d..%d" % (lo, hi)

    md = ["# 性能与能效（自动生成：scripts/make_tables.py）\n",
          "- 平台 `%s`，时钟 %.0f MHz（5 ns 约束收敛）；cycles 与背靠背帧周期为 RTL 仿真实测。" % (part_label, F_CLK / 1e6),
          "- 基线 `full` 向量无关估算功耗：总 %.3f W = 动态 %.3f W + 器件静态 %.3f W；各变体取各自实现后的向量无关功耗。" %
          (p_tot_full, p_dyn_full, p_sta_full),
          "- 口径：`GOPS = elem/s × %d / 1e9`（sub、exp、add、mul，倒数摊到整向量）。\n" % OPS_PER_ELEM,
          md_table(["路线", "N", "cycles/vector", "帧周期(cycles)", "µs/vector", "吞吐 Melem/s", "GOPS",
                    "pJ/op(总功耗)", "GOPS/W(总功耗)", "pJ/op(仅动态)", "GOPS/W(仅动态)", "nJ/vector(总)"],
                   [[r["route"], r["n"], r["cycles"], r["period"], "%.3f" % r["us_per_vec"], "%.1f" % r["melem_s"],
                     "%.3f" % r["gops"], "%.0f" % r["pj_op_total"], "%.2f" % r["gops_w_total"],
                     "%.0f" % r["pj_op_dyn"], "%.1f" % r["gops_w_dyn"], "%.0f" % r["nj_vec_total"]] for r in rows]),
          "门级仿真活动率（SAIF）标注功耗与能效（`scripts/run_power.py`，共 %d 个网表 / %d 个负载，非上板实测）。"
          "**每行的 latency 与帧周期取自该负载自己的门级仿真日志**，四个派生指标按 "
          "`ops/s = %.0f MHz × N × %d / 帧周期` 逐行计算；掩码负载的 N 按帧长计（含被屏蔽元素），"
          "其帧周期与无掩码负载不同，不互相借用：\n"
          % (len({r["variant"] for r in saif_rows}), len(saif_rows), F_CLK / 1e6, OPS_PER_ELEM),
          md_table(["负载", "变体", "路线", "N", "iters", "掩码", "latency(拍)", "帧周期(拍)", "吞吐 Melem/s",
                    "总功耗(W)", "动态(W)", "静态(W)", "pJ/op(总)", "GOPS/W(总)", "pJ/op(动态)", "GOPS/W(动态)", "网表仿真"],
                   [[r["workload"], r["variant"], r["mode"], r["n"], r["iters"], "是" if r["mask"] else "否",
                     span(r["lat_min"], r["lat_max"]), span(r["per_min"], r["per_max"]), "%.2f" % r["melem_s"],
                     r["p_total_w"], r["p_dynamic_w"], r["p_static_w"],
                     "%.0f" % r["pj_op_total"], "%.2f" % r["gops_w_total"], "%.0f" % r["pj_op_dyn"],
                     "%.1f" % r["gops_w_dyn"], r["gate_sim"]] for r in saif_rows])]
    with open(os.path.join(RES_DIR, "perf_energy.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")

    # ------------------------------------------------------------ three-level comparison
    cmp_md = ["# 三级对比（自动生成：scripts/make_tables.py）\n"]
    by_rm = {(r["mode"], r["iters"], r["n"]): r for r in rows if not r["top1"]}
    r_pla = by_rm[(0, 4, 128)]
    r_dlut = by_rm.get((2, 2, 128))
    r_nat = by_rm.get((4, 2, 128))
    r_nat1 = by_rm.get((4, 1, 128))
    cmp_rows = []
    cpu_rows = {(r["impl"], r["n"]): r for r in cpu.get("rows", [])}
    for impl, nm in CPU_IMPLS:
        c = cpu_rows.get((impl, 128))
        if c:
            eps = c["elem_per_s"]
            med = c.get("melem_median", eps / 1e6)
            cmp_rows.append([nm, cpu.get("info", {}).get("cpu", ""),
                             "%.1f（中位 %.1f）" % (eps / 1e6, med), "%.3f" % (eps * 4 / 1e9),
                             "%.0f（标称 PBP 假设，非实测）" % cpu_power_w,
                             "%.0f" % (cpu_power_w / (eps * 4) * 1e12),
                             "%.3f" % (eps * 4 / 1e9 / cpu_power_w)])
            metrics["cpu_%s_n128_melem_s" % impl] = eps / 1e6
            metrics["cpu_%s_n128_melem_median" % impl] = med
            metrics["cpu_%s_n128_pj_op" % impl] = cpu_power_w / (eps * 4) * 1e12
            metrics["cpu_%s_n128_gops_w" % impl] = eps * 4 / 1e9 / cpu_power_w
    cmp_rows.append(["基线 full（PLA h=0.125, 4NR, 200 MHz）",
                     "%s，%s LUT / %s FF / %s DSP" % (part_label, full["lut"], full["ff"], full["dsp"]),
                     "%.1f" % r_pla["melem_s"], "%.3f" % r_pla["gops"],
                     "%.3f（总）/ %.3f（动态）" % (p_tot_full, p_dyn_full),
                     "%.0f / %.0f" % (r_pla["pj_op_total"], r_pla["pj_op_dyn"]),
                     "%.2f / %.1f" % (r_pla["gops_w_total"], r_pla["gops_w_dyn"])])
    if r_dlut and "v2_direct_seed2" in syn:
        sv = syn["v2_direct_seed2"]
        cmp_rows.append(["v2 直查 95-LUT + 2 步 NR（200 MHz）",
                         "%s，%s LUT / %s FF / %s DSP" % (part_label, sv["lut"], sv["ff"], sv["dsp"]),
                         "%.1f" % r_dlut["melem_s"], "%.3f" % r_dlut["gops"],
                         "%s（总）/ %s（动态）" % (sv["p_total_w"], sv["p_dynamic_w"]),
                         "%.0f / %.0f" % (r_dlut["pj_op_total"], r_dlut["pj_op_dyn"]),
                         "%.2f / %.1f" % (r_dlut["gops_w_total"], r_dlut["gops_w_dyn"])])
    if r_nat and "v2_online_nat" in syn:
        sv = syn["v2_online_nat"]
        cmp_rows.append(["v2 自然底 Online + 2 步 NR（200 MHz）",
                         "%s，%s LUT / %s FF / %s DSP / %s BRAM" % (part_label, sv["lut"], sv["ff"], sv["dsp"], sv["bram_tile"]),
                         "%.1f" % r_nat["melem_s"], "%.3f" % r_nat["gops"],
                         "%s（总）/ %s（动态）" % (sv["p_total_w"], sv["p_dynamic_w"]),
                         "%.0f / %.0f" % (r_nat["pj_op_total"], r_nat["pj_op_dyn"]),
                         "%.2f / %.1f" % (r_nat["gops_w_total"], r_nat["gops_w_dyn"])])
    if r_nat1 and "v2_online_nat" in syn:
        sv = syn["v2_online_nat"]
        cmp_rows.append(["v2 自然底 Online + 1 步 NR（200 MHz）",
                         "%s，%s LUT / %s FF / %s DSP / %s BRAM" % (part_label, sv["lut"], sv["ff"], sv["dsp"], sv["bram_tile"]),
                         "%.1f" % r_nat1["melem_s"], "%.3f" % r_nat1["gops"],
                         "%s（总）/ %s（动态）" % (sv["p_total_w"], sv["p_dynamic_w"]),
                         "%.0f / %.0f" % (r_nat1["pj_op_total"], r_nat1["pj_op_dyn"]),
                         "%.2f / %.1f" % (r_nat1["gops_w_total"], r_nat1["gops_w_dyn"])])
    cmp_md.append("## 1. CPU 基线 vs 基线/v2 硬件设计（N=128）\n")
    cmp_md.append("硬件行的功耗为各变体的向量无关估算值；CPU 行 B/C 为两遍 PLA 路线的 Python/numpy 实现，D–F 为 v2 同算法 numpy 实现，"
                  "G–J 为手工编写的原生 C（`-O3 -march=native` 编译）单线程实现且 H–J 全行与定点 golden 逐位一致。"
                  "跨算法、同算法 numpy 与同算法原生 C 的吞吐及能效比值在 5.5 中分开列出。\n")
    cmp_md.append(md_table(["实现", "平台", "吞吐 Melem/s", "GOPS", "功耗 (W)", "pJ/op(总/动)", "GOPS/W(总/动)"], cmp_rows))
    cmp_md.append("## 2. 已发表工作（引自公开文献，工艺/位宽/功能范围不同，不可直接绝对值排序）\n")
    cmp_md.append(md_table(["作品", "工艺 / 平台", "频率", "资源 / 面积", "能效 / 效率", "精度"], PUBLISHED))
    with open(os.path.join(RES_DIR, "compare.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(cmp_md) + "\n")
    with open(os.path.join(RES_DIR, "metrics.json"), "w", encoding="utf-8") as f:
        json.dump(metrics, f, indent=1, ensure_ascii=False)

    # ------------------------------------------------------------ modules.md & fig_resources
    hu = hier_util(os.path.join(SYN_DIR, "full", "util_route_hier.rpt"))
    role = {
        "softmax_top": "整机合计", "(softmax_top)": "顶层自身：FSM、计数器、acc、credit、cfg 锁存",
        "g_exp.u_exp": "exp 单元合计（sub_clamp + 两条路线）", "u_exp": "exp 单元合计",
        "(u_exp)": "路线选择 mux", "g_iexp.u_iexp": "exp_iexp：i-exp 路线（9 级）",
        "g_pla.u_pla": "exp_pla：PLA 路线（ROM 240 项 + MAC，6 级）",
        "g_sub.u_sub": "sub_clamp：x−max、域判定", "u_sub": "sub_clamp：x−max、域判定",
        "u_fifo": "out_fifo：32×9 输出 FIFO", "u_in_buf": "in_buf：256×8 分布式 RAM",
        "u_max": "max：流式最大值", "u_mul": "mul25：共享乘法器（2×DSP48E1）",
        "u_recip": "recip：LOD/种子表 + NR 时序机", "u_requant": "requant：饱和输出",
    }
    with open(os.path.join(RES_DIR, "modules.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("# 基线主设计分模块资源（实现后，syn/full/util_route_hier.rpt）\n\n")
        f.write(md_table(["实例", "功能", "LUT", "其中 LUTRAM", "其中 SRL", "FF", "DSP48E1"],
                         [["&nbsp;&nbsp;" * r["depth"] + r["inst"], role.get(r["inst"], r["module"]), r["lut"], r["lutram"],
                           r["srl"], r["ff"], r["dsp"]] for r in hu]))

    fig, axs = plt.subplots(1, 2, figsize=(13.5, 4.6))
    mods = [r for r in hu if r["depth"] in (1, 2) and not r["inst"].startswith("(") and "u_exp" not in r["inst"]]
    top_own = next((r for r in hu if r["inst"] == "(softmax_top)"), None)
    labels = [r["inst"].replace("g_pla.", "").replace("g_iexp.", "").replace("g_sub.", "") for r in mods] + (
        ["top(FSM/计数)"] if top_own else [])
    luts = [r["lut"] for r in mods] + ([top_own["lut"]] if top_own else [])
    ffs = [r["ff"] for r in mods] + ([top_own["ff"]] if top_own else [])
    dsps = [r["dsp"] for r in mods] + ([0] if top_own else [])
    xs = range(len(labels))
    axs[0].bar([x - 0.2 for x in xs], luts, width=0.4, label="LUT", color="#1f77b4")
    axs[0].bar([x + 0.2 for x in xs], ffs, width=0.4, label="FF", color="#ff7f0e")
    for x, d, l, f_ in zip(xs, dsps, luts, ffs):
        if d:
            axs[0].text(x, max(l, f_) + 6, "%d DSP" % d, ha="center", fontsize=8, color="#d62728")
    axs[0].set_xticks(list(xs)); axs[0].set_xticklabels(labels, rotation=30, ha="right", fontsize=8)
    axs[0].set_ylabel("数量")
    axs[0].set_title("(a) 基线主设计分模块资源（%s LUT / %s FF / %s DSP）" % (full["lut"], full["ff"], full["dsp"]), fontsize=9.5)
    axs[0].legend(fontsize=8)

    order = [v for v in ("pla_h0p125", "iexp", "full", "full_online",
                         "v2_direct_seed2", "v2_direct_top1", "v2_direct_mask", "v2_online_nat", "v2_online_nat_top1",
                         "v2_online_nat_mask", "v2_full") if v in syn]
    names = {"pla_h0p125": "PLA\nh=0.125", "iexp": "i-exp",
             "full": "基线\nfull", "full_online": "基线+\nbase2",
             "v2_direct_seed2": "v2 直查\nLUT", "v2_direct_top1": "v2 直查\n+top1", "v2_direct_mask": "v2 直查\n+Mask",
             "v2_online_nat": "v2 自然底\nOnline", "v2_online_nat_top1": "v2 自然底\n+top1",
             "v2_online_nat_mask": "v2 自然底\n+Mask", "v2_full": "v2 全配\nfull"}
    xs = range(len(order))
    axs[1].bar([x - 0.2 for x in xs], [int(syn[v]["lut"]) for v in order], width=0.4, label="LUT", color="#1f77b4")
    axs[1].bar([x + 0.2 for x in xs], [int(syn[v]["ff"]) for v in order], width=0.4, label="FF", color="#ff7f0e")
    for x, v in zip(xs, order):
        axs[1].text(x, max(int(syn[v]["lut"]), int(syn[v]["ff"])) + 12, "%s DSP" % syn[v]["dsp"],
                    ha="center", fontsize=8, color="#d62728")
    axs[1].set_xticks(list(xs)); axs[1].set_xticklabels([names[v] for v in order], fontsize=7.5)
    axs[1].set_title("(b) 基线与 v2 各变体整机资源（%s @200 MHz）" % part_label, fontsize=9.5)
    axs[1].legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_resources.png"))
    plt.close(fig)

    # fig_compare
    if cpu_rows:
        fig, axs = plt.subplots(1, 2, figsize=(14.6, 4.6))
        bars = [("CPU FP32\n(numpy)", cpu_rows.get(("fp32", 128)), None, "#7f7f7f"),
                ("CPU v2 直查\n(numpy int64)", cpu_rows.get(("v2_dlut_int", 128)), None, "#bcbd22"),
                ("CPU 自然底\n(numpy int64)", cpu_rows.get(("v2_nat_int", 128)), None, "#8c564b"),
                ("CPU 自然底\n(原生 C -O3)", cpu_rows.get(("c_nat_o3", 128)), None, "#9467bd"),
                ("CPU v2 直查\n(原生 C -O3)", cpu_rows.get(("c_dlut_o3", 128)), None, "#1f77b4"),
                ("基线 PLA\n(4NR)", None, r_pla, "#2ca02c"),
                ("v2 直查 LUT\n(2NR)", None, r_dlut, "#17becf"),
                ("v2 自然底\nOnline(2NR)", None, r_nat, "#e377c2"),
                ("v2 自然底\nOnline(1NR)", None, r_nat1, "#d62728")]
        bars = [b for b in bars if b[1] is not None or b[2] is not None]
        lab = [b[0] for b in bars]
        thr = [(b[1]["elem_per_s"] / 1e6) if b[1] is not None else b[2]["melem_s"] for b in bars]
        epo = [(cpu_power_w / (b[1]["elem_per_s"] * 4) * 1e12) if b[1] is not None else b[2]["pj_op_dyn"] for b in bars]
        col = [b[3] for b in bars]
        nb = len(bars)
        axs[0].bar(range(nb), thr, color=col)
        axs[0].set_xticks(range(nb)); axs[0].set_xticklabels(lab, fontsize=7.2)
        axs[0].set_ylabel("吞吐 (Melem/s)，N=128；硬件 @200 MHz")
        for i, v in enumerate(thr):
            axs[0].text(i, v + max(thr) * 0.02, "%.1f" % v, ha="center", fontsize=8)
        axs[0].set_title("(a) 吞吐对比（CPU 为本机单线程最快值；同算法软件单列）", fontsize=9.5)
        axs[1].bar(range(nb), epo, color=col)
        axs[1].set_xticks(range(nb)); axs[1].set_xticklabels(lab, fontsize=7.2)
        axs[1].set_yscale("log")
        axs[1].set_ylabel("每 op 能耗 (pJ/op，FPGA 取向量无关动态功耗)")
        for i, v in enumerate(epo):
            if v > 0:
                axs[1].text(i, v * 1.12, "%.0f" % v, ha="center", fontsize=8)
        axs[1].set_title("(b) 每 op 能耗（CPU 按标称 %.0f W 假设，非实测）" % cpu_power_w, fontsize=9.5)
        fig.tight_layout()
        fig.savefig(os.path.join(FIG_DIR, "fig_compare.png"))
        plt.close(fig)
    print("[tables] %d SAIF workloads re-derived from their own gate-level periods -> results/perf_energy.md, "
          "saif_energy.csv, compare.md, metrics.json ; figs fig_resources.png, fig_compare.png" % len(saif_rows))


if __name__ == "__main__":
    main()
