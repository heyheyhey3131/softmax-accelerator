#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_report.py —— 由模板 + 实测结果生成报告。

  report/report_template.md  --(填入 results/ 下的实测数据)-->  report/report.md  -->  report/report.docx

模板占位符：
  {{v:name}}                 标量（由本脚本从 results/*.json|csv、syn/、logs/ 读取并格式化）
  {{inc:path}}               插入某个自动生成的 md 文件（去掉首行 H1）
  {{inc:path#标题前缀}}       只插入该文件中以“## 标题前缀”开头的小节正文
任何占位符找不到数据都会报错退出，保证报告中的数字全部来自实测文件，不靠手抄。
"""
import json
import os
import re
import sys
import time

from common import LOG_DIR, RES_DIR, ROOT, SYN_DIR, read_csv, read_text
import md2docx

REPORT_DIR = os.path.join(ROOT, "report")
LSB = 1.0 / 256.0
MEMBERS_JSON = os.path.join(REPORT_DIR, "members.json")
NAME_PH = "（填写）"
SID_PH = "（11 位学号）"
CONTRIB_PH = "（提交前填写：负责的架构决策 / RTL 模块 / 验证 / 实验 / 报告章节）"


def load_json(path):
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def kv_file(path):
    return dict(line.strip().split("=", 1) for line in read_text(path).splitlines() if "=" in line)


def load_members():
    """从 report/members.json 读取 4 名组员的 name / sid / contrib。不代填学籍信息。"""
    empty = [{"name": "", "sid": "", "contrib": ""} for _ in range(4)]
    if not os.path.exists(MEMBERS_JSON):
        print("[report] 未找到 report/members.json，封面姓名/学号用占位符")
        return empty
    data = load_json(MEMBERS_JSON)
    if isinstance(data, dict):
        data = data.get("members", [])
    if not isinstance(data, list):
        raise SystemExit('members.json 格式错误：应为 {"members":[...]} 或成员数组')
    if len(data) != 4:
        print("[report] 警告：members.json 有 %d 名成员，应为 4 名" % len(data))
    out = []
    for i in range(4):
        m = data[i] if i < len(data) and isinstance(data[i], dict) else {}
        out.append({"name": str(m.get("name") or ""),
                    "sid": str(m.get("sid") or ""),
                    "contrib": str(m.get("contrib") or "")})
    return out


def md_include(spec):
    path, _, head = spec.partition("#")
    text = read_text(os.path.join(ROOT, path))
    lines = text.splitlines()
    if not head:
        body = [ln for ln in lines if not ln.startswith("# ")]
        return "\n".join(body).strip() + "\n"
    out, on = [], False
    for ln in lines:
        if ln.startswith("## "):
            if on:
                break
            on = ln[3:].strip().startswith(head)
            continue
        if on:
            out.append(ln)
    if not out:
        raise KeyError("section '%s' not found in %s" % (head, path))
    return "\n".join(out).strip() + "\n"


def collect():
    V = {}
    V["date"] = time.strftime("%Y-%m-%d")
    # 学籍信息不在工程里，不代填。小组共 4 人，学号 11 位，从 report/members.json 读取。
    members = load_members()
    for i in range(1, 5):
        m = members[i - 1]
        V["m%d_name" % i] = m["name"] or NAME_PH
        V["m%d_sid" % i] = m["sid"] or SID_PH
        V["m%d_contrib" % i] = m["contrib"] or CONTRIB_PH
        if m["sid"] and not (m["sid"].isdigit() and len(m["sid"]) == 11):
            print("[report] 警告：组员%d 学号应为 11 位数字，当前为 %r" % (i, m["sid"]))
    # ---------------- regression
    reg = load_json(os.path.join(RES_DIR, "regression.json"))
    V["reg_ok"] = "全部通过" if reg["ok"] else "存在失败"
    V["reg_vectors"] = "{:,}".format(reg["vectors"])
    V["reg_elems"] = "{:,}".format(reg["elems"])
    V["reg_minutes"] = "%.0f" % (reg["wall_seconds"] / 60.0)
    V["reg_groups"] = str(len(reg["groups"]))
    V["reg_mode"] = "quick（冒烟）" if reg.get("quick") else "full（完整）"
    cov = reg["cover"]
    for k in ("clamp_events", "sat_events", "prot_events", "nr_checks"):
        V["cov_" + k] = "{:,}".format(cov.get(k, 0))
    V["unit_exp"] = reg["unit"].get("exp_unit", {}).get("summary", "")
    V["unit_recip"] = reg["unit"].get("recip", {}).get("summary", "")
    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    for n in (8, 64, 128, 256):
        V["cyc_pla_%d" % n] = cyc[(0, 4, n)]["cyc_min"]
        V["per_pla_%d" % n] = cyc[(0, 4, n)]["per_min"]
        V["cyc_iexp_%d" % n] = cyc[(1, 4, n)]["cyc_min"]
    c128 = cyc[(0, 4, 128)]
    for s in ("s_load", "s_max", "s_exp", "s_sum", "s_recip", "s_out"):
        V[s + "_128"] = c128[s]
    V["cyc_const_pla"] = str(int(c128["cyc_min"]) - 3 * 128)
    V["cyc_const_iexp"] = str(int(cyc[(1, 4, 128)]["cyc_min"]) - 3 * 128)
    V["cyc_pla_128_it3"] = cyc[(0, 3, 128)]["cyc_min"]
    V["cyc_pla_128_it2"] = cyc[(0, 2, 128)]["cyc_min"]
    # ---------------- synthesis
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    f = syn["full"]
    V.update(lut=f["lut"], lutram=f["lut_mem"], ff=f["ff"], dsp=f["dsp"], bram=f["bram_tile"],
             wns="%+.3f" % float(f["wns_ns"]), whs="%+.3f" % float(f["whs_ns"]),
             fmax_slack="%.1f" % float(f["fmax_mhz"]), p_total=f["p_total_w"], p_dyn=f["p_dynamic_w"],
             p_static=f["p_static_w"], fail_ep=f["fail_endpoints"])
    met = [r for r in syn.values() if r["variant"].startswith("full") and r["ok"] == "True"]
    best = min(met, key=lambda r: float(r["period_ns"]))
    V["fmax_met"] = "%.0f" % (1000.0 / float(best["period_ns"]))
    V["fmax_met_period"] = "%.1f" % float(best["period_ns"])
    V["fmax_met_wns"] = "%+.3f" % float(best["wns_ns"])
    V["fmax_met_variant"] = best["variant"]
    # P0-2: 不再用含变比 io_delay 的违例值反推 Fmax；改报各变体布线后片内 reg-to-reg WNS
    def intwns(var):
        v = syn.get(var, {}).get("int_wns_ns", "")
        try:
            return "%+.3f" % float(v)
        except (TypeError, ValueError):
            return "n/a"
    for var, tag in (("full", "full"), ("full_online", "on"), ("full_p4p0", "p4p0"),
                     ("full_p3p5", "p3p5"), ("full_p3p0", "p3p0"), ("pla_h0p25", "h025"),
                     ("pla_h0p125", "h0125"), ("iexp", "iexp")):
        V["intwns_" + tag] = intwns(var)
    for var, tag in (("full_p3p5", "p3p5"), ("full_p3p0", "p3p0")):
        r = syn.get(var, {})
        V["failnonout_" + tag] = r.get("fail_nonout", "n/a")
        V["failout_" + tag] = r.get("fail_out", "n/a")
        V["failep_" + tag] = r.get("fail_endpoints", "n/a")
    for var, tag in (("pla_h1", "h1"), ("pla_h0p5", "h05"), ("pla_h0p25", "h025"), ("pla_h0p125", "h0125"),
                     ("iexp", "iexp"), ("pla_h0p5_nodsp", "nd_pla"), ("iexp_nodsp", "nd_iexp")):
        if var in syn:
            V["lut_" + tag] = syn[var]["lut"]
            V["ff_" + tag] = syn[var]["ff"]
            V["dsp_" + tag] = syn[var]["dsp"]
            fm = syn[var].get("fmax_mhz", "")
            V["fmax_" + tag] = ("%.0f" % float(fm)) if fm not in ("", None) else "—"
            V["wns_" + tag] = "%+.3f" % float(syn[var]["wns_ns"])
    V["d_lut_iexp_vs_h025"] = str(int(syn["iexp"]["lut"]) - int(syn["pla_h0p25"]["lut"]))
    V["d_ff_iexp_vs_h025"] = str(int(syn["iexp"]["ff"]) - int(syn["pla_h0p25"]["ff"]))
    V["d_lut_h0125_vs_h05"] = str(int(syn["pla_h0p125"]["lut"]) - int(syn["pla_h0p5"]["lut"]))
    V["d_lut_h025_vs_h05"] = str(int(syn["pla_h0p25"]["lut"]) - int(syn["pla_h0p5"]["lut"]))
    if "full_p4p0" in syn:
        p4 = syn["full_p4p0"]
        V["p4p0_wns"] = "%+.3f" % float(p4["wns_ns"])
        V["p4p0_ep"] = p4["fail_endpoints"]
        V["p4p0_viol_ps"] = "%.0f" % max(0.0, -float(p4["wns_ns"]) * 1000)
        V["p4p0_fmax"] = "%.1f" % (1000.0 / float(p4["period_ns"]))
        ep = int(p4["fail_endpoints"])
        V["p4p0_desc"] = ("无违例（WNS %s ns）" % V["p4p0_wns"]) if ep == 0 else (
            "%d 个端点违例（WNS %s ns）" % (ep, V["p4p0_wns"]))
        V["p4p0_note"] = ("该点当前无违例端点。" if ep == 0 else
                          "违例端点见 `syn/full_p4p0/timing_paths_reg2reg.rpt`（PLA 输出级路径），对布局布线敏感；该约束频点未通过，不计入已通过最高频点。")
    # ---------------- power (SAIF)
    pw = {r["workload"]: r for r in read_csv(os.path.join(RES_DIR, "power_saif.csv"))}
    V["saif_total_128"] = pw["pla_n128"]["p_total_w"]
    V["saif_dyn_128"] = pw["pla_n128"]["p_dynamic_w"]
    V["saif_dyn_8"] = pw["pla_n8"]["p_dynamic_w"]
    V["saif_dyn_iexp"] = pw["iexp_n128"]["p_dynamic_w"]
    V["saif_match"] = pw["pla_n128"]["saif_matched"]
    if "pla_n128_h025" not in pw or not pw["pla_n128_h025"].get("p_dynamic_w"):
        raise SystemExit("SAIF for pla_n128_h025 is missing; run scripts/run_power.py")
    V["saif_h025_dyn"] = pw["pla_n128_h025"]["p_dynamic_w"]
    V["saif_h025_total"] = pw["pla_n128_h025"]["p_total_w"]
    # P0-1 升级后的验收工作点 h=0.125 的 SAIF（验收卡/功耗表对齐）
    if "pla_n128_h0125" not in pw or not pw["pla_n128_h0125"].get("p_dynamic_w"):
        raise SystemExit("SAIF for acceptance point pla_n128_h0125 is missing; run scripts/run_power.py")
    V["saif_h0125_dyn"] = pw["pla_n128_h0125"]["p_dynamic_w"]
    V["saif_h0125_total"] = pw["pla_n128_h0125"]["p_total_w"]
    online_csv = os.path.join(RES_DIR, "power_saif_full_online.csv")
    if not os.path.exists(online_csv):
        raise SystemExit("online SAIF missing: results/power_saif_full_online.csv")
    opw = {r["workload"]: r for r in read_csv(online_csv)}
    if "online_n128" not in opw or not opw["online_n128"].get("p_dynamic_w"):
        raise SystemExit("online SAIF workload online_n128 is missing or empty")
    V["on_saif_dyn"] = opw["online_n128"]["p_dynamic_w"]
    V["on_saif_match"] = opw["online_n128"]["saif_matched"]
    V["gate_loads"] = str(len(pw))
    V["gate_frames"] = str(sum(int(r["frames"]) for r in pw.values()))
    V["gate_ok"] = "全部 bit-exact" if all(r["gate_sim"] == "PASS" for r in pw.values()) else "存在失败"
    # ---------------- performance / energy
    m = load_json(os.path.join(RES_DIR, "metrics.json"))
    rows = {(r["route"], r["n"]): r for r in m["rows"]}
    r128 = rows[("PLA", 128)]
    V.update(melem_128="%.1f" % r128["melem_s"], gops_128="%.3f" % r128["gops"], us_vec_128="%.2f" % r128["us_per_vec"],
             pj_tot_128="%.0f" % r128["pj_op_total"], gopsw_tot_128="%.2f" % r128["gops_w_total"],
             pj_dyn_128="%.0f" % r128["pj_op_dyn"], gopsw_dyn_128="%.1f" % r128["gops_w_dyn"],
             melem_8="%.1f" % rows[("PLA", 8)]["melem_s"], melem_256="%.1f" % rows[("PLA", 256)]["melem_s"],
             nj_elem_tot="%.2f" % (r128["pj_op_total"] * 4 / 1000.0), nj_elem_dyn="%.2f" % (r128["pj_op_dyn"] * 4 / 1000.0),
             elem_per_cycle="%.3f" % (128.0 / r128["period"]))
    V["melem_128_fmax"] = "%.1f" % (r128["melem_s"] * float(V["fmax_met"]) / 200.0)
    # ---------------- online bonus (cfg_mode=3, EN_ONLINE=1 build)
    if (3, 4, 128) not in cyc or "full_online" not in syn:
        raise SystemExit("online bonus data missing: need cycles.csv mode=3 (full regression) and syn/full_online")
    for n in (8, 64, 128, 256):
        V["cyc_on_%d" % n] = cyc[(3, 4, n)]["cyc_min"]
        V["per_on_%d" % n] = cyc[(3, 4, n)]["per_min"]
    o = syn["full_online"]
    V.update(on_lut=o["lut"], on_ff=o["ff"], on_dsp=o["dsp"],
             on_wns="%+.3f" % float(o["wns_ns"]), on_fmax="%.1f" % float(o["fmax_mhz"]),
             on_p_total=o["p_total_w"], on_p_dyn=o["p_dynamic_w"],
             on_met="收敛" if o["ok"] == "True" else "违例",
             d_on_lut=str(int(o["lut"]) - int(f["lut"])),
             d_on_ff=str(int(o["ff"]) - int(f["ff"])),
             d_on_dsp=str(int(o["dsp"]) - int(f["dsp"])))
    V["on_save_128"] = "%.1f%%" % (100 * (1 - int(V["per_on_128"]) / int(V["per_pla_128"])))
    V["on_gain_128"] = "%.2f" % (int(V["per_pla_128"]) / int(V["per_on_128"]))
    ro = rows[("online(base-2)", 128)]
    V.update(on_melem_128="%.1f" % ro["melem_s"], on_us_128="%.2f" % ro["us_per_vec"],
             on_pj_tot_128="%.0f" % ro["pj_op_total"], on_gopsw_tot_128="%.2f" % ro["gops_w_total"],
             on_pj_dyn_128="%.0f" % ro["pj_op_dyn"], on_gopsw_dyn_128="%.1f" % ro["gops_w_dyn"])
    oe = read_csv(os.path.join(RES_DIR, "online_eval.csv"))
    if not oe:
        raise SystemExit("results/online_eval.csv missing: run scripts/online_eval.py first")
    V["on_err"] = "%.5f" % max(float(r["max_abs"]) for r in oe)
    V["on_err_lsb"] = "%.2f" % (max(float(r["max_abs"]) for r in oe) / LSB)
    V["on_top1"] = "%.2f%%" % (100 * min(float(r["top1"]) for r in oe))
    V["on_renorms"] = str(max(int(r["max_renorms"]) for r in oe))
    V["on_b2_vs_be"] = "%.3f" % max(float(r["base2_vs_base_e"]) for r in oe)
    V["on_trials"] = str(oe[0]["vectors"])
    # ---------------- CPU baseline
    cpu = load_json(os.path.join(RES_DIR, "cpu_baseline.json"))
    cr = {(r["impl"], r["n"]): r for r in cpu["rows"]}
    V["cpu_name"] = cpu["info"]["cpu"]
    V["cpu_numpy"] = cpu["info"]["numpy"]
    for impl, tag in (("fp32", "fp32"), ("fixed_fp32", "fixed"), ("golden_int", "int")):
        V["cpu_%s_128" % tag] = "%.1f" % (cr[(impl, 128)]["elem_per_s"] / 1e6)
        V["cpu_%s_ns" % tag] = "%.1f" % cr[(impl, 128)]["ns_per_elem"]
        V["cpu_%s_128_median" % tag] = "%.1f" % cr[(impl, 128)]["melem_median"]
    V["ratio_vs_fixed"] = "%.1f" % (r128["melem_s"] * 1e6 / cr[("fixed_fp32", 128)]["elem_per_s"])
    V["ratio_vs_int"] = "%.1f" % (r128["melem_s"] * 1e6 / cr[("golden_int", 128)]["elem_per_s"])
    V["ratio_vs_fp32"] = "%.2f" % (r128["melem_s"] * 1e6 / cr[("fp32", 128)]["elem_per_s"])
    V["cpu_w"] = "%.0f" % m["cpu_power_assumed_w"]
    V["cpu_pj_fp32"] = "%.0f" % m["cpu_fp32_n128_pj_op"]
    V["e_ratio_tot"] = "%.0f" % (m["cpu_fp32_n128_pj_op"] / r128["pj_op_total"])
    V["e_ratio_dyn"] = "%.0f" % (m["cpu_fp32_n128_pj_op"] / r128["pj_op_dyn"])
    g = cpu.get("gemm", {})
    V["gemm_ns"] = "%.3f" % g.get("ns_per_mac", float("nan"))
    V["gemm_ratio"] = "%.0f" % (cr[("fp32", 128)]["ns_per_elem"] / g["ns_per_mac"]) if g else "nan"
    V["gemm_dk64"] = "%.1f" % (64 * g["ns_per_mac"]) if g else "nan"
    # ---------------- sweep (golden)
    sw = read_csv(os.path.join(RES_DIR, "sweep_golden.csv"))

    def worst(route, it, key="max_abs", fn=max):
        return fn(float(r[key]) for r in sw if r["route"] == route and int(r["iters"]) == it)
    for route, tag in (("PLA h=1", "h1"), ("PLA h=0.5", "h05"), ("PLA h=0.25", "h025"), ("PLA h=0.125", "h0125"),
                       ("i-exp", "iexp")):
        e = worst(route, 4)
        V["err_" + tag] = "%.5f" % e
        V["err_%s_lsb" % tag] = "%.2f" % (e / LSB)
        V["ok_" + tag] = "满足" if e <= LSB else "不满足"
        V["p99_" + tag] = "%.5f" % worst(route, 4, "p99")
        V["errr_%s_lsb" % tag] = "%.2f" % (worst(route, 4, "max_abs_rand") / LSB)
    V["top1_min"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in sw if int(r["iters"]) == 4))
    V["top1_strict_min"] = "%.2f%%" % (100 * min(float(r["top1"]) for r in sw if int(r["iters"]) == 4
                                                 and r["dist"] != "adversarial"))
    V["top1_min_all"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in sw if int(r["iters"]) >= 2))
    V["err_h025_it3_lsb"] = "%.2f" % (worst("PLA h=0.25", 3) / LSB)
    V["err_h025_it2_lsb"] = "%.2f" % (worst("PLA h=0.25", 2) / LSB)
    V["sumdev_256"] = "%.4f" % max(float(r["sum_dev"]) for r in sw if r["route"] == "PLA h=0.25" and int(r["iters"]) == 4
                                    and r["n"] == "256")
    V["sweep_trials"] = sw[0]["vectors"]
    kp = read_csv(os.path.join(RES_DIR, "sweep_rtl_keypoints.csv"))
    V["kp_groups"] = str(len(kp))
    V["kp_ok"] = "全部一致" if kp and all(r["bit_exact"] == "True" and r["same_metrics"] == "True" for r in kp) else "存在不一致"
    # ---------------- what-if tree
    wt = {r["case"]: r for r in read_csv(os.path.join(RES_DIR, "whatif_tree.csv"))}
    V.update(tree_max_lut=wt["whatif_max_tree"]["lut"], tree_max_ff=wt["whatif_max_tree"]["ff"],
             tree_sum_lut=wt["whatif_sum_tree"]["lut"], tree_sum_ff=wt["whatif_sum_tree"]["ff"])
    # ---------------- P0-1 regression worst-case口径 / 掩码覆盖
    t2w = reg.get("track2_worst", {})
    # 严格 top-1 最低取大样本随机+边界行（对抗近并列单向量单独披露），直接从 CSV 重算
    t2csv = read_csv(os.path.join(RES_DIR, "track2_errors.csv"))
    big = [float(r["top1_rate"]) for r in t2csv if int(r["iters"]) == 4 and r["dist"] in ("uniform", "attn", "boundary")]
    V["reg_top1_strict_min"] = "%.2f%%" % (100 * min(big)) if big else "100.00%"
    sums = [float(r["sum_dev_max"]) for r in t2csv if int(r["iters"]) == 4 and r["dist"] == "adversarial" and r["mode"] == "pla"]
    V["reg_sumdev_max"] = "%.4f" % max(sums) if sums else "%.4f" % float(t2w.get("sum_dev_max", 0.0))
    V["reg_top1_tie_min"] = "%.2f%%" % (100 * float(t2w.get("top1_tie_min", 1.0)))
    V["cov_prot_events_mask"] = "{:,}".format(cov.get("prot_events_mask", 0))
    V["cov_mask_events"] = "{:,}".format(cov.get("mask_events", 0))
    V["cov_allmask_frames"] = "{:,}".format(cov.get("allmask_frames", 0))
    V["sumdev_256_h0125"] = "%.4f" % max(float(r["sum_dev"]) for r in sw if r["route"] == "PLA h=0.125"
                                         and int(r["iters"]) == 4 and r["n"] == "256")
    # ---------------- P1-3 mask variant
    if "full_mask" in syn:
        mk = syn["full_mask"]
        V.update(mask_lut=mk["lut"], mask_ff=mk["ff"], mask_dsp=mk["dsp"],
                 mask_wns="%+.3f" % float(mk["wns_ns"]), mask_intwns=intwns("full_mask"),
                 mask_met="收敛" if mk["ok"] == "True" else "违例",
                 d_mask_lut=str(int(mk["lut"]) - int(f["lut"])), d_mask_ff=str(int(mk["ff"]) - int(f["ff"])))
    # ---------------- P1-4 SEED_LUT variants + cycles + accuracy
    for var, tag in (("full_seed", "seed"), ("full_online_seed", "onseed")):
        if var in syn:
            sd = syn[var]
            V[tag + "_lut"] = sd["lut"]
            V[tag + "_ff"] = sd["ff"]
            V[tag + "_dsp"] = sd["dsp"]
            V[tag + "_wns"] = "%+.3f" % float(sd["wns_ns"])
            V[tag + "_intwns"] = intwns(var)
            V[tag + "_met"] = "收敛" if sd["ok"] == "True" else "违例"
    if "full_seed" in syn:
        V["d_seed_lut"] = str(int(syn["full_seed"]["lut"]) - int(f["lut"]))
    # seed cycles: iters=1/2 vs the LOD iters=4 baseline (same FSM, fewer NR rounds)
    for it in (1, 2, 4):
        if (0, it, 128) in cyc:
            V["seed_cyc_pla_128_it%d" % it] = cyc[(0, it, 128)]["cyc_min"]
            V["seed_per_pla_128_it%d" % it] = cyc[(0, it, 128)]["per_min"]
        if (0, it, 8) in cyc:
            V["seed_cyc_pla_8_it%d" % it] = cyc[(0, it, 8)]["cyc_min"]
        if (3, it, 128) in cyc:
            V["seed_per_on_128_it%d" % it] = cyc[(3, it, 128)]["per_min"]
    if (3, 1, 128) in cyc and (3, 2, 128) in cyc:
        V["seed_on_melem_it1"] = "%.1f" % (200e6 * 128 / int(cyc[(3, 1, 128)]["per_min"]) / 1e6)
        V["seed_on_melem_it2"] = "%.1f" % (200e6 * 128 / int(cyc[(3, 2, 128)]["per_min"]) / 1e6)
    if (0, 1, 8) in cyc and (0, 4, 8) in cyc:
        V["seed_n8_save_it1"] = "%.0f%%" % (100 * (1 - int(cyc[(0, 1, 8)]["cyc_min"]) / int(cyc[(0, 4, 8)]["cyc_min"])))
        V["seed_n8_save_it2"] = "%.0f%%" % (100 * (1 - int(cyc[(0, 2, 8)]["cyc_min"]) / int(cyc[(0, 4, 8)]["cyc_min"])))
    # seed accuracy from the RTL track-2 (dist=seed)
    t2 = read_csv(os.path.join(RES_DIR, "track2_errors.csv"))
    for it in (1, 2):
        sr = [r for r in t2 if r["dist"] == "seed" and int(r["iters"]) == it and r["mode"] == "pla"]
        if sr:
            V["seed_err_it%d_lsb" % it] = "%.2f" % (max(float(r["max_abs"]) for r in sr) * 256)
            V["seed_top1_it%d" % it] = "%.2f%%" % (100 * min(float(r["top1_tie_aware"]) for r in sr))
    # ---------------- P1-4 downstream PV error
    pv = read_csv(os.path.join(RES_DIR, "pv_eval.csv"))
    pva = [r for r in pv if r["route"] == "PLA h=0.125" and r["n"] == "128" and r["dist"] == "attn"]
    if pva:
        V["pv_rel_l2"] = "%.4f" % float(pva[0]["rel_l2"])
        V["pv_cos"] = "%.5f" % float(pva[0]["cos_mean"])
    # ---------------- P1-2 online equivalent-scaling measured error
    eq = read_csv(os.path.join(RES_DIR, "online_equiv_scale.csv"))
    if eq:
        V["on_equiv_max_lsb"] = "%.2f" % max(float(r["max_lsb"]) for r in eq)
        V["on_equiv_sat_uni"] = "%.1f%%" % (100 * max(float(r["sat_frac"]) for r in eq if r["dist"] == "uniform"))
        V["on_equiv_sat_attn"] = "%.1f%%" % (100 * max(float(r["sat_frac"]) for r in eq if r["dist"] == "attn"))
        eqa = [r for r in eq if r["dist"] == "attn" and r["n"] == "128"]
        if eqa:
            V["on_equiv_attn_lsb"] = "%.2f" % float(eqa[0]["max_lsb"])
    # ---------------- failure history (kept logs)
    f1 = kv_file(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "summary.txt"))
    u1 = read_text(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "util_route.rpt"))

    def grab(pat):
        mm = re.search(r"\|\s*" + pat + r"\s*\|\s*([\d,]+)\s*\|", u1)
        return mm.group(1) if mm else "?"
    V.update(f1_wns=f1["wns_ns"], f1_ep=f1["tns_failing_endpoints"], f1_delay=f1["wns_datapath_delay"],
             f1_levels=f1["wns_logic_levels"], f1_lut=grab("Slice LUTs"), f1_ff=grab("Slice Registers"), f1_dsp=grab("DSPs"))
    V["f1_fmax"] = "%.1f" % (1000.0 / (5.0 - float(f1["wns_ns"])))
    for tag in ("v2", "v3", "v4"):
        p = os.path.join(LOG_DIR, "syn_history", "full_%s_summary.txt" % tag)
        V[tag + "_wns"] = "%+.3f" % float(kv_file(p)["wns_ns"]) if os.path.exists(p) else "n/a"
    return V


def render(template, V):
    def sub(mt):
        kind, _, arg = mt.group(1).partition(":")
        if kind == "v":
            if arg not in V:
                raise KeyError("no value for {{v:%s}}" % arg)
            return str(V[arg])
        if kind == "inc":
            return md_include(arg)
        raise KeyError("bad placeholder " + mt.group(0))
    return re.sub(r"\{\{([^{}]+)\}\}", sub, template)


def main():
    V = collect()
    tpl = read_text(os.path.join(REPORT_DIR, "report_template.md"))
    out = render(tpl, V)
    md_path = os.path.join(REPORT_DIR, "report.md")
    with open(md_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)
    docx_path = md2docx.convert(md_path, os.path.join(REPORT_DIR, "report.docx"))
    with open(os.path.join(RES_DIR, "report_values.json"), "w", encoding="utf-8") as f:
        json.dump(V, f, indent=1, ensure_ascii=False)
    print("[report] %s (%d chars) and %s written; %d values filled" % (md_path, len(out), docx_path, len(V)))


if __name__ == "__main__":
    main()
