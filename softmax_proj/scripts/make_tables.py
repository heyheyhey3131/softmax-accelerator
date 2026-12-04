#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
make_tables.py —— 由实测结果生成性能/能效/对比表与图（不运行 EDA 工具）。

输入（均为前序脚本的实测输出）：
  results/synth_summary.csv   (run_synth.py)      资源 / 时序 / 向量无关功耗
  results/cycles.csv          (run_regression.py) RTL 仿真实测 cycles/vector 与帧周期
  results/cpu_baseline.json   (baseline_cpu.py)   CPU 基线吞吐
  results/power_saif.csv      (run_power.py，可选) 门级仿真活动率标注功耗
  syn/full/util_route_hier.rpt                    分模块资源
输出：results/perf_energy.md / .csv、results/compare.md、results/metrics.json、
      report/figs/fig_resources.png、fig_compare.png

口径（资料包 §8.2）：
  吞吐  elem/s = f_clk × N / 帧周期(cycles)              帧周期 = 背靠背相邻帧起点间隔（实测）
  GOPS = elem/s × 4 / 1e9      每元素 4 个 op（sub、exp、add、mul），倒数摊到整向量
  pJ/op = P / (ops/s)；GOPS/W = GOPS / P
  P 给两种口径：片上总功耗（含器件静态）与仅动态功耗；另给 SAIF 标注值（若有）。
"""
import csv
import json
import os
import re

from common import FIG_DIR, RES_DIR, SYN_DIR, fs, md_table, read_csv, read_text, setup_mpl

OPS_PER_ELEM = 4
F_CLK = 200e6
CPU_POWER_W = 28.0     # Intel i5-1240P nominal Processor Base Power; an ASSUMPTION, not measured
N_LIST = [8, 64, 128, 256]

# published works, numbers quoted from the resource package section 8.1 (not re-measured)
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


def main():
    plt = setup_mpl()
    os.makedirs(FIG_DIR, exist_ok=True)
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    saif = {r["workload"]: r for r in read_csv(os.path.join(RES_DIR, "power_saif.csv"))}
    # P0-3: merge the online SAIF so its efficiency columns are filled too
    for r in read_csv(os.path.join(RES_DIR, "power_saif_full_online.csv")):
        saif[r["workload"]] = r
    cpu = {}
    p = os.path.join(RES_DIR, "cpu_baseline.json")
    if os.path.exists(p):
        with open(p, "r", encoding="utf-8") as f:
            cpu = json.load(f)
    full = syn.get("full")
    if not full or not cyc:
        raise SystemExit("need results/synth_summary.csv (full) and results/cycles.csv first")

    p_tot, p_dyn, p_sta = fnum(full["p_total_w"]), fnum(full["p_dynamic_w"]), fnum(full["p_static_w"])
    metrics = dict(f_clk_mhz=F_CLK / 1e6, ops_per_elem=OPS_PER_ELEM, p_total_w=p_tot, p_dynamic_w=p_dyn,
                   p_static_w=p_sta, cpu_power_assumed_w=CPU_POWER_W, rows=[])

    # ------------------------------------------------------------ FPGA performance / energy
    rows = []
    p_tot_full, p_dyn_full = p_tot, p_dyn
    for mode, name in ((0, "PLA"), (1, "i-exp"), (3, "online(base-2)")):
        if mode == 3:                       # bonus route: power of the EN_ONLINE build
            if "full_online" not in syn:
                continue
            p_tot, p_dyn = fnum(syn["full_online"]["p_total_w"]), fnum(syn["full_online"]["p_dynamic_w"])
        else:
            p_tot, p_dyn = p_tot_full, p_dyn_full
        for n in N_LIST:
            c = cyc.get((mode, 4, n))
            if not c:
                continue
            cycles, period = int(c["cyc_min"]), int(c["per_min"])
            eps = F_CLK * n / period
            ops = eps * OPS_PER_ELEM
            wl = "%s_n%d" % ({0: "pla", 1: "iexp", 3: "online"}[mode], n)
            ps = fnum(saif.get(wl, {}).get("p_total_w"))
            pds = fnum(saif.get(wl, {}).get("p_dynamic_w"))
            row = dict(route=name, n=n, cycles=cycles, period=period, us_per_vec=period / F_CLK * 1e6,
                       melem_s=eps / 1e6, gops=ops / 1e9,
                       pj_op_total=p_tot / ops * 1e12, gops_w_total=ops / 1e9 / p_tot,
                       pj_op_dyn=p_dyn / ops * 1e12, gops_w_dyn=ops / 1e9 / p_dyn,
                       nj_vec_total=p_tot * period / F_CLK * 1e9,
                       p_saif_total=ps, p_saif_dyn=pds,
                       pj_op_saif_total=(ps / ops * 1e12 if ps else None),
                       gops_w_saif_total=(ops / 1e9 / ps if ps else None),
                       pj_op_saif_dyn=(pds / ops * 1e12 if pds else None),
                       gops_w_saif_dyn=(ops / 1e9 / pds if pds else None))
            rows.append(row)
    p_tot, p_dyn = p_tot_full, p_dyn_full
    metrics["rows"] = rows
    with open(os.path.join(RES_DIR, "perf_energy.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    def fmt(v, spec="%.2f"):
        return "-" if v is None else spec % v

    md = ["# 性能与能效（自动生成：scripts/make_tables.py）\n",
          "- 时钟 %.0f MHz（约束 5 ns，实现后时序满足，WNS=%s ns）；iters=4；cycles 与帧周期为 RTL 仿真实测。" % (F_CLK / 1e6, full["wns_ns"]),
          "- 向量无关功耗（report_power）：总 %.3f W = 动态 %.3f W + 器件静态 %.3f W。" % (p_tot, p_dyn, p_sta),
          "- GOPS = elem/s × %d / 1e9（sub、exp、add、mul；倒数摊到整向量）。online(base-2) 行为加分项，功耗取 full_online 变体。\n" % OPS_PER_ELEM,
          md_table(["路线", "N", "cycles/vector", "帧周期(cycles)", "µs/vector", "吞吐 Melem/s", "GOPS",
                    "pJ/op(总功耗)", "GOPS/W(总功耗)", "pJ/op(仅动态)", "GOPS/W(仅动态)", "nJ/vector(总功耗)"],
                   [[r["route"], r["n"], r["cycles"], r["period"], "%.3f" % r["us_per_vec"], "%.1f" % r["melem_s"],
                     "%.3f" % r["gops"], "%.0f" % r["pj_op_total"], "%.2f" % r["gops_w_total"],
                     "%.0f" % r["pj_op_dyn"], "%.1f" % r["gops_w_dyn"], "%.0f" % r["nj_vec_total"]] for r in rows])]
    if saif:
        # P0-3: every SAIF workload gets its four efficiency columns filled, by matching
        # the workload to the perf row of the same route/N (ops = elem/s x 4).  Previously
        # pla_n128_h025 / pla_n128_uniform / online_n128 fell through the name lookup and
        # showed "-".  h does not change cycles, so h=0.5/0.25/0.125 share the PLA row ops.
        route_of_mode = {0: "PLA", 1: "i-exp", 3: "online(base-2)"}

        def wl_mode_n(wl):
            mode = 3 if wl.startswith("online") else (1 if wl.startswith("iexp") else 0)
            mm = re.search(r"_n(\d+)", wl)
            return mode, (int(mm.group(1)) if mm else None)

        row_by_route_n = {(r["route"], r["n"]): r for r in rows}
        saif_rows = []
        for k, v in saif.items():
            mode, n = wl_mode_n(k)
            pr = row_by_route_n.get((route_of_mode[mode], n))
            ps, pds = fnum(v.get("p_total_w")), fnum(v.get("p_dynamic_w"))
            if pr and ps:
                ops = pr["melem_s"] * 1e6 * OPS_PER_ELEM
                saif_rows.append([k, v["p_total_w"], v["p_dynamic_w"], v["p_static_w"],
                                  "%.0f" % (ps / ops * 1e12), "%.2f" % (ops / 1e9 / ps),
                                  "%.0f" % (pds / ops * 1e12) if pds else "-",
                                  "%.1f" % (ops / 1e9 / pds) if pds else "-",
                                  v.get("gate_sim", "")])
            else:
                saif_rows.append([k, v["p_total_w"], v["p_dynamic_w"], v["p_static_w"], "-", "-", "-", "-",
                                  v.get("gate_sim", "")])
        md.append("门级仿真活动率（SAIF）标注功耗（run_power.py；负载为对应 N 的 attn/uniform 分布背靠背帧）。"
                  "能效按同路线/N 的实测吞吐折算（ops = elem/s × %d）；h 不改变周期，故 h=0.5/0.25/0.125 共用 PLA 行吞吐。"
                  "online_n128 取自 full_online 网表。\n" % OPS_PER_ELEM)
        md.append(md_table(["负载", "总功耗(W)", "动态(W)", "静态(W)", "pJ/op(总)", "GOPS/W(总)", "pJ/op(动态)", "GOPS/W(动态)",
                            "网表功能仿真"], saif_rows))
    with open(os.path.join(RES_DIR, "perf_energy.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")

    # ------------------------------------------------------------ three-level comparison
    cmp_md = ["# 三级对比（自动生成：scripts/make_tables.py）\n"]
    r128 = next(r for r in rows if r["route"] == "PLA" and r["n"] == 128)
    cmp_rows = []
    cpu_rows = {(r["impl"], r["n"]): r for r in cpu.get("rows", [])}
    for impl, nm in (("fp32", "CPU A) FP32 numpy"), ("fixed_fp32", "CPU B) 定点复现(FP32 执行)"),
                     ("golden_int", "CPU C) golden 整数(int64)")):
        c = cpu_rows.get((impl, 128))
        if c:
            eps = c["elem_per_s"]
            cmp_rows.append([nm, cpu.get("info", {}).get("cpu", ""), "%.1f" % (eps / 1e6), "%.3f" % (eps * 4 / 1e9),
                             "%.0f（标称 PBP，非实测）" % CPU_POWER_W, "%.0f" % (CPU_POWER_W / (eps * 4) * 1e12),
                             "%.3f" % (eps * 4 / 1e9 / CPU_POWER_W)])
            metrics["cpu_%s_n128_melem_s" % impl] = eps / 1e6
            metrics["cpu_%s_n128_pj_op" % impl] = CPU_POWER_W / (eps * 4) * 1e12
            metrics["cpu_%s_n128_gops_w" % impl] = eps * 4 / 1e9 / CPU_POWER_W
    cmp_rows.append(["本设计（PLA，N=128，200 MHz）", "xc7z020-1，%s LUT / %s FF / %s DSP" % (full["lut"], full["ff"], full["dsp"]),
                     "%.1f" % r128["melem_s"], "%.3f" % r128["gops"], "%.3f（总，向量无关估算）" % p_tot,
                     "%.0f" % r128["pj_op_total"], "%.2f" % r128["gops_w_total"]])
    cmp_rows.append(["本设计（同上，仅动态功耗口径）", "同上", "%.1f" % r128["melem_s"], "%.3f" % r128["gops"],
                     "%.3f（动态）" % p_dyn, "%.0f" % r128["pj_op_dyn"], "%.1f" % r128["gops_w_dyn"]])
    cmp_md.append("## 1. CPU 基线 vs 本设计（N=128）\n")
    cmp_md.append(md_table(["实现", "平台", "吞吐 Melem/s", "GOPS", "功耗 (W)", "pJ/op", "GOPS/W"], cmp_rows))
    cmp_md.append("## 2. 已发表工作（数字直接引自资料包 §8.1，未复测；工艺/位宽/功能范围各不相同）\n")
    cmp_md.append(md_table(["作品", "工艺 / 平台", "频率", "资源 / 面积", "能效 / 效率", "精度"], PUBLISHED))
    with open(os.path.join(RES_DIR, "compare.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(cmp_md) + "\n")
    with open(os.path.join(RES_DIR, "metrics.json"), "w", encoding="utf-8") as f:
        json.dump(metrics, f, indent=1, ensure_ascii=False)

    # ------------------------------------------------------------ figures
    # fig_resources: per-module LUT/FF of the main design + variants
    hu = hier_util(os.path.join(SYN_DIR, "full", "util_route_hier.rpt"))
    role = {"softmax_top": "整机合计", "(softmax_top)": "顶层自身：FSM、计数器、acc、credit、cfg 锁存",
            "u_exp": "exp 单元合计（sub_clamp + 两条路线）", "(u_exp)": "路线选择 mux",
            "g_iexp.u_iexp": "exp_iexp：i-exp 路线（9 级）", "g_pla.u_pla": "exp_pla：PLA 路线（ROM 240 项 + MAC，6 级）",
            "u_sub": "sub_clamp：x−max、域判定", "u_fifo": "out_fifo：32×9 输出 FIFO", "u_in_buf": "in_buf：256×8 输入缓冲",
            "u_max": "max：流式最大值", "u_mul": "mul25：共享乘法器", "u_recip": "recip：LOD + NR 时序机",
            "u_requant": "requant：饱和"}
    with open(os.path.join(RES_DIR, "modules.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("# 主设计分模块资源（实现后，syn/full/util_route_hier.rpt）\n\n")
        f.write(md_table(["实例", "功能", "LUT", "其中 LUTRAM", "其中 SRL", "FF", "DSP48E1"],
                         [["&nbsp;&nbsp;" * r["depth"] + r["inst"], role.get(r["inst"], r["module"]), r["lut"], r["lutram"],
                           r["srl"], r["ff"], r["dsp"]] for r in hu]))
    fig, axs = plt.subplots(1, 2, figsize=(12.5, 5.4))
    mods = [r for r in hu if r["depth"] in (1, 2) and not r["inst"].startswith("(") and r["inst"] != "u_exp"]
    top_own = next((r for r in hu if r["inst"] == "(softmax_top)"), None)
    labels = [r["inst"].replace("g_pla.", "").replace("g_iexp.", "") for r in mods] + (["top(FSM/计数)"] if top_own else [])
    luts = [r["lut"] for r in mods] + ([top_own["lut"]] if top_own else [])
    ffs = [r["ff"] for r in mods] + ([top_own["ff"]] if top_own else [])
    dsps = [r["dsp"] for r in mods] + ([0] if top_own else [])
    xs = range(len(labels))
    axs[0].bar([x - 0.2 for x in xs], luts, width=0.4, label="LUT", color="#1f77b4")
    axs[0].bar([x + 0.2 for x in xs], ffs, width=0.4, label="FF", color="#ff7f0e")
    for x, d, l, f_ in zip(xs, dsps, luts, ffs):
        if d:
            axs[0].text(x, max(l, f_) + 6, "%d DSP" % d, ha="center", fontsize=fs(8), color="#d62728")
    axs[0].set_xticks(list(xs))
    axs[0].set_xticklabels(labels, rotation=40, ha="right", fontsize=fs(8))
    axs[0].set_ylabel("数量")
    axs[0].set_title("(a) 分模块资源（实现后）", fontsize=fs(10))
    axs[0].legend(fontsize=fs(8))
    order = [v for v in ("pla_h1", "pla_h0p5", "pla_h0p25", "pla_h0p125", "iexp", "full", "pla_h0p5_nodsp", "iexp_nodsp") if v in syn]
    names = {"pla_h1": "h=1", "pla_h0p5": "h=0.5", "pla_h0p25": "h=0.25", "pla_h0p125": "h=0.125",
             "iexp": "i-exp", "full": "全可配", "pla_h0p5_nodsp": "h=0.5\n无DSP", "iexp_nodsp": "i-exp\n无DSP"}
    xs = range(len(order))
    axs[1].bar([x - 0.2 for x in xs], [int(syn[v]["lut"]) for v in order], width=0.4, label="LUT", color="#1f77b4")
    axs[1].bar([x + 0.2 for x in xs], [int(syn[v]["ff"]) for v in order], width=0.4, label="FF", color="#ff7f0e")
    axs[1].set_xticks(list(xs))
    axs[1].set_xticklabels([names[v] for v in order], rotation=35, ha="right", fontsize=fs(8))
    axs[1].set_title("(b) 各综合变体资源（约束 5 ns）", fontsize=fs(10))
    axs[1].legend(fontsize=fs(8))
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_resources.png"))
    plt.close(fig)

    # fig_compare: throughput and energy/op, CPU vs this design
    if cpu_rows:
        fig, axs = plt.subplots(1, 2, figsize=(11.5, 5.0))
        lab = ["CPU\nFP32", "CPU\n定点", "CPU\nint64", "本设计\n总功耗", "本设计\n仅动态"]
        thr = [cpu_rows[(k, 128)]["elem_per_s"] / 1e6 for k in ("fp32", "fixed_fp32", "golden_int")] + [r128["melem_s"]] * 2
        epo = [CPU_POWER_W / (cpu_rows[(k, 128)]["elem_per_s"] * 4) * 1e12 for k in ("fp32", "fixed_fp32", "golden_int")] + \
              [r128["pj_op_total"], r128["pj_op_dyn"]]
        col = ["#7f7f7f", "#7f7f7f", "#7f7f7f", "#2ca02c", "#98df8a"]
        axs[0].bar(range(4), thr[:4], color=col[:4])
        axs[0].set_xticks(range(4))
        axs[0].set_xticklabels(lab[:3] + ["本设计\n(200 MHz)"], fontsize=fs(8))
        axs[0].set_yscale("log")
        axs[0].set_ylabel("吞吐 (Melem/s)，N=128")
        for i, v in enumerate(thr[:4]):
            axs[0].text(i, v * 1.08, "%.1f" % v, ha="center", fontsize=fs(8))
        axs[0].set_title("(a) 吞吐", fontsize=fs(10))
        axs[1].bar(range(5), epo, color=col)
        axs[1].set_xticks(range(5))
        axs[1].set_xticklabels(lab, fontsize=fs(8))
        axs[1].set_yscale("log")
        axs[1].set_ylabel("能耗 (pJ/op)，N=128")
        for i, v in enumerate(epo):
            txt = ("%.0fk" % (v / 1e3)) if v >= 1e4 else ("%.0f" % v)
            axs[1].text(i, v * 1.08, txt, ha="center", fontsize=fs(8))
        axs[1].set_title("(b) 每 op 能耗（CPU 按标称 %.0f W）" % CPU_POWER_W, fontsize=fs(10))
        fig.tight_layout()
        fig.savefig(os.path.join(FIG_DIR, "fig_compare.png"))
        plt.close(fig)
    print("[tables] -> results/perf_energy.md, compare.md, metrics.json ; figs fig_resources.png, fig_compare.png")


if __name__ == "__main__":
    main()
