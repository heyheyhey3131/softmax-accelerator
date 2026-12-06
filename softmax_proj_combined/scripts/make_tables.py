#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
make_tables.py —— 由实测结果生成性能/能效/三级对比表与图（覆盖基线 + v2 升级路线，无 SAIF 空列）。
"""
import csv
import json
import os
import re

from common import FIG_DIR, FPGA_PART, RES_DIR, SYN_DIR, md_table, read_csv, read_text, setup_mpl

OPS_PER_ELEM = 4
F_CLK = 200e6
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


def load_all_saif():
    saif = {}
    for fname in ("power_saif.csv", "power_saif_full_online.csv",
                  "power_saif_v2_direct_seed2.csv", "power_saif_v2_direct_mask.csv",
                  "power_saif_v2_online_nat.csv", "power_saif_v2_online_nat_mask.csv",
                  "power_saif_v2_full.csv"):
        path = os.path.join(RES_DIR, fname)
        if os.path.exists(path):
            for r in read_csv(path):
                saif[r["workload"]] = r
    return saif


def main():
    plt = setup_mpl()
    os.makedirs(FIG_DIR, exist_ok=True)
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    saif = load_all_saif()
    cpu = {}
    p = os.path.join(RES_DIR, "cpu_baseline.json")
    if os.path.exists(p):
        with open(p, "r", encoding="utf-8") as f:
            cpu = json.load(f)
    full = syn.get("full")
    if not full or not cyc:
        raise SystemExit("need results/synth_summary.csv (full) and results/cycles.csv first")

    part_label = full.get("part", FPGA_PART)
    cpu_power_w = _cpu_nominal_power(cpu.get("info", {}).get("cpu", ""))
    p_tot_full, p_dyn_full, p_sta_full = fnum(full["p_total_w"]), fnum(full["p_dynamic_w"]), fnum(full["p_static_w"])
    metrics = dict(part=part_label, f_clk_mhz=F_CLK / 1e6, ops_per_elem=OPS_PER_ELEM,
                   p_total_w=p_tot_full, p_dynamic_w=p_dyn_full, p_static_w=p_sta_full,
                   cpu_power_assumed_w=cpu_power_w, rows=[])

    # route_specs: (logical_mode, iters, route_label, syn_variant, saif_prefix)
    route_specs = [
        (0, 4, "PLA(基线, 4NR)",        "full",            "pla"),
        (1, 4, "i-exp(基线, 4NR)",      "full",            "iexp"),
        (3, 4, "online base-2(4NR)",   "full_online",     "online"),
        (2, 2, "v2 直查 95-LUT(2NR)",  "v2_direct_seed2", "v2_dlut"),
        (2, 1, "v2 直查 95-LUT(1NR)",  "v2_direct_seed2", "v2_dlut"),
        (4, 2, "v2 自然底 Online(2NR)", "v2_online_nat",   "v2_nat"),
        (4, 1, "v2 自然底 Online(1NR)", "v2_online_nat",   "v2_nat"),
    ]

    rows = []
    for mode, iters, name, sv, spfx in route_specs:
        if sv not in syn:
            continue
        p_tot = fnum(syn[sv]["p_total_w"])
        p_dyn = fnum(syn[sv]["p_dynamic_w"])
        for n in N_LIST:
            c = cyc.get((mode, iters, n))
            if not c:
                continue
            cycles, period = int(c["cyc_min"]), int(c["per_min"])
            eps = F_CLK * n / period
            ops = eps * OPS_PER_ELEM
            wl = "%s_n%d%s" % (spfx, n, "_it1" if iters == 1 else "")
            if mode == 0 and n == 128 and "pla_n128_h0125" in saif:
                wl = "pla_n128_h0125"
            ps = fnum(saif.get(wl, {}).get("p_total_w"))
            pds = fnum(saif.get(wl, {}).get("p_dynamic_w"))
            rows.append(dict(
                route=name, mode=mode, iters=iters, syn_variant=sv, n=n,
                cycles=cycles, period=period, us_per_vec=period / F_CLK * 1e6,
                melem_s=eps / 1e6, gops=ops / 1e9,
                pj_op_total=p_tot / ops * 1e12, gops_w_total=ops / 1e9 / p_tot,
                pj_op_dyn=p_dyn / ops * 1e12, gops_w_dyn=ops / 1e9 / p_dyn,
                nj_vec_total=p_tot * period / F_CLK * 1e9,
                p_saif_total=ps, p_saif_dyn=pds,
                pj_op_saif_total=(ps / ops * 1e12 if ps else None),
                gops_w_saif_total=(ops / 1e9 / ps if ps else None),
                pj_op_saif_dyn=(pds / ops * 1e12 if pds else None),
                gops_w_saif_dyn=(ops / 1e9 / pds if pds else None),
            ))
    metrics["rows"] = rows
    with open(os.path.join(RES_DIR, "perf_energy.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    def fmt(v, spec="%.2f"):
        return "-" if v is None else spec % v

    # Map every SAIF workload cleanly to its exact (mode, iters, n) for zero blank cells!
    mode_map = {"pla": 0, "iexp": 1, "dlut": 2, "online2": 3, "online_nat": 4}
    saif_rows_md = []
    for wl, v in saif.items():
        m_id = mode_map.get(v.get("mode", ""))
        it_v = int(v.get("iters", 4))
        n_v = int(v.get("n", 128))
        c = cyc.get((m_id, it_v, n_v))
        ps = fnum(v.get("p_total_w"))
        pds = fnum(v.get("p_dynamic_w"))
        if c and ps and pds:
            ops = (F_CLK * n_v / int(c["per_min"])) * OPS_PER_ELEM
            pj_t, gw_t = ps / ops * 1e12, ops / 1e9 / ps
            pj_d, gw_d = pds / ops * 1e12, ops / 1e9 / pds
        else:
            pj_t = gw_t = pj_d = gw_d = None
        saif_rows_md.append([
            wl, v.get("variant", "full"), v.get("mode", ""), n_v, it_v,
            v.get("p_total_w", "-"), v.get("p_dynamic_w", "-"), v.get("p_static_w", "-"),
            fmt(pj_t, "%.0f"), fmt(gw_t, "%.2f"), fmt(pj_d, "%.0f"), fmt(gw_d, "%.1f"),
            v.get("gate_sim", ""),
        ])

    md = ["# 性能与能效（自动生成：scripts/make_tables.py）\n",
          "- 平台 `%s`，时钟 %.0f MHz（5 ns 约束收敛）；cycles 与背靠背帧周期为 RTL 仿真实测。" % (part_label, F_CLK / 1e6),
          "- 基线 `full` 向量无关估算功耗：总 %.3f W = 动态 %.3f W + 器件静态 %.3f W；各 v2 变体取对应实现后功耗。" %
          (p_tot_full, p_dyn_full, p_sta_full),
          "- 口径：`GOPS = elem/s × %d / 1e9`（sub、exp、add、mul，倒数摊到整向量）。\n" % OPS_PER_ELEM,
          md_table(["路线", "N", "cycles/vector", "帧周期(cycles)", "µs/vector", "吞吐 Melem/s", "GOPS",
                    "pJ/op(总功耗)", "GOPS/W(总功耗)", "pJ/op(仅动态)", "GOPS/W(仅动态)", "nJ/vector(总)"],
                   [[r["route"], r["n"], r["cycles"], r["period"], "%.3f" % r["us_per_vec"], "%.1f" % r["melem_s"],
                     "%.3f" % r["gops"], "%.0f" % r["pj_op_total"], "%.2f" % r["gops_w_total"],
                     "%.0f" % r["pj_op_dyn"], "%.1f" % r["gops_w_dyn"], "%.0f" % r["nj_vec_total"]] for r in rows])]
    if saif_rows_md:
        md.append("门级仿真活动率（SAIF）标注功耗与能效（`scripts/run_power.py`，全负载均补齐能效列，非上板实测）：\n")
        md.append(md_table(["负载", "变体", "路线", "N", "iters", "总功耗(W)", "动态(W)", "静态(W)",
                            "pJ/op(总)", "GOPS/W(总)", "pJ/op(动态)", "GOPS/W(动态)", "网表仿真"],
                           saif_rows_md))
    with open(os.path.join(RES_DIR, "perf_energy.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")

    # ------------------------------------------------------------ three-level comparison
    cmp_md = ["# 三级对比（自动生成：scripts/make_tables.py）\n"]
    by_rm = {(r["mode"], r["iters"], r["n"]): r for r in rows}
    r_pla = by_rm[(0, 4, 128)]
    r_dlut = by_rm.get((2, 2, 128))
    r_nat = by_rm.get((4, 2, 128))
    r_nat1 = by_rm.get((4, 1, 128))
    cmp_rows = []
    cpu_rows = {(r["impl"], r["n"]): r for r in cpu.get("rows", [])}
    for impl, nm in (("fp32", "CPU A) FP32 numpy"),
                     ("fixed_fp32", "CPU B) 定点复现(FP32, h=0.125)"),
                     ("golden_int", "CPU C) golden 整数(int64, h=0.125)"),
                     ("v2_dlut_int", "CPU D) v2 直查 LUT+2NR(int64)")):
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
                         "v2_direct_seed2", "v2_direct_mask", "v2_online_nat", "v2_online_nat_mask", "v2_full") if v in syn]
    names = {"pla_h0p125": "PLA\nh=0.125", "iexp": "i-exp",
             "full": "基线\nfull", "full_online": "基线+\nbase2",
             "v2_direct_seed2": "v2 直查\nLUT", "v2_direct_mask": "v2 直查\n+Mask",
             "v2_online_nat": "v2 自然底\nOnline", "v2_online_nat_mask": "v2 自然底\n+Mask", "v2_full": "v2 全配\nfull"}
    xs = range(len(order))
    axs[1].bar([x - 0.2 for x in xs], [int(syn[v]["lut"]) for v in order], width=0.4, label="LUT", color="#1f77b4")
    axs[1].bar([x + 0.2 for x in xs], [int(syn[v]["ff"]) for v in order], width=0.4, label="FF", color="#ff7f0e")
    for x, v in zip(xs, order):
        axs[1].text(x, max(int(syn[v]["lut"]), int(syn[v]["ff"])) + 12, "%s DSP" % syn[v]["dsp"],
                    ha="center", fontsize=8, color="#d62728")
    axs[1].set_xticks(list(xs)); axs[1].set_xticklabels([names[v] for v in order], fontsize=8)
    axs[1].set_title("(b) 基线与 v2 各变体整机资源（%s @200 MHz）" % part_label, fontsize=9.5)
    axs[1].legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_resources.png"))
    plt.close(fig)

    # fig_compare
    if cpu_rows:
        fig, axs = plt.subplots(1, 2, figsize=(13.2, 4.4))
        lab = ["CPU FP32\n(numpy)", "CPU 定点\n(h=0.125)", "基线 PLA\n(4NR)", "v2 直查 LUT\n(2NR)",
               "v2 自然底\nOnline(2NR)", "v2 自然底\nOnline(1NR)"]
        thr = [cpu_rows[("fp32", 128)]["elem_per_s"] / 1e6,
               cpu_rows[("fixed_fp32", 128)]["elem_per_s"] / 1e6,
               r_pla["melem_s"],
               r_dlut["melem_s"] if r_dlut else 0,
               r_nat["melem_s"] if r_nat else 0,
               r_nat1["melem_s"] if r_nat1 else 0]
        epo = [cpu_power_w / (cpu_rows[("fp32", 128)]["elem_per_s"] * 4) * 1e12,
               cpu_power_w / (cpu_rows[("fixed_fp32", 128)]["elem_per_s"] * 4) * 1e12,
               r_pla["pj_op_dyn"],
               r_dlut["pj_op_dyn"] if r_dlut else 0,
               r_nat["pj_op_dyn"] if r_nat else 0,
               r_nat1["pj_op_dyn"] if r_nat1 else 0]
        col = ["#7f7f7f", "#a0a0a0", "#2ca02c", "#17becf", "#e377c2", "#d62728"]
        axs[0].bar(range(6), thr, color=col)
        axs[0].set_xticks(range(6)); axs[0].set_xticklabels(lab, fontsize=7.8)
        axs[0].set_ylabel("吞吐 (Melem/s)，N=128 @200 MHz")
        for i, v in enumerate(thr):
            axs[0].text(i, v + max(thr) * 0.02, "%.1f" % v, ha="center", fontsize=8)
        axs[0].set_title("(a) 吞吐对比（v2 自然底 Online 1NR 达 %.1f Melem/s）" % (r_nat1["melem_s"] if r_nat1 else 0), fontsize=9.5)
        axs[1].bar(range(6), epo, color=col)
        axs[1].set_xticks(range(6)); axs[1].set_xticklabels(lab, fontsize=7.8)
        axs[1].set_yscale("log")
        axs[1].set_ylabel("每 op 能耗 (pJ/op，FPGA 取动态功耗)")
        for i, v in enumerate(epo):
            if v > 0:
                axs[1].text(i, v * 1.12, "%.0f" % v, ha="center", fontsize=8)
        axs[1].set_title("(b) 每 op 能耗（CPU 按标称 %.0f W 假设，非实测）" % cpu_power_w, fontsize=9.5)
        fig.tight_layout()
        fig.savefig(os.path.join(FIG_DIR, "fig_compare.png"))
        plt.close(fig)
    print("[tables] -> results/perf_energy.md, compare.md, metrics.json ; figs fig_resources.png, fig_compare.png")


if __name__ == "__main__":
    main()
