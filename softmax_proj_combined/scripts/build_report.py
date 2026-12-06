#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_report.py —— 由模板 + 全量实测结果文件自动填充生成 report/report.md 与 report/report.docx。
任何占位符缺失都会报错退出，确保报告中不存在任何手抄或虚构数字。
"""
import json
import os
import re
import sys
import time

from common import FPGA_PART, LOG_DIR, RES_DIR, ROOT, SYN_DIR, VIVADO_VER, part_family, read_csv, read_text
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
    empty = [{"name": "", "sid": "", "contrib": ""} for _ in range(4)]
    if not os.path.exists(MEMBERS_JSON):
        return empty
    data = load_json(MEMBERS_JSON)
    if isinstance(data, dict):
        data = data.get("members", [])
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
    members = load_members()
    for i in range(1, 5):
        m = members[i - 1]
        V["m%d_name" % i] = m["name"] or NAME_PH
        V["m%d_sid" % i] = m["sid"] or SID_PH
        V["m%d_contrib" % i] = m["contrib"] or CONTRIB_PH

    # ---------------- regression
    reg = load_json(os.path.join(RES_DIR, "regression.json"))
    V["vivado_ver"] = reg.get("vivado_ver") or VIVADO_VER
    V["reg_ok"] = "全部通过" if reg["ok"] else "存在失败"
    V["reg_vectors"] = "{:,}".format(reg["vectors"])
    V["reg_elems"] = "{:,}".format(reg["elems"])
    V["reg_minutes"] = "%.1f" % (reg["wall_seconds"] / 60.0)
    V["reg_groups"] = str(len(reg["groups"]))
    V["reg_mode"] = "quick（冒烟）" if reg.get("quick") else "full（完整）"
    cov = reg["cover"]
    for k in ("clamp_events", "sat_events", "prot_events", "prot_events_mask", "mask_events", "allmask_frames",
              "nr_checks", "online_renorm_events", "online_nat_renorm_events", "online_nat_renorm_max_shift"):
        V["cov_" + k] = "{:,}".format(cov.get(k, 0))
    V["unit_exp"] = reg["unit"].get("exp_unit", {}).get("summary", "")
    V["unit_recip"] = reg["unit"].get("recip", {}).get("summary", "")
    V["unit_recip_seed"] = reg["unit"].get("recip_seed", {}).get("summary", "")

    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    for n in (8, 64, 128, 256):
        V["cyc_pla_%d" % n] = cyc[(0, 4, n)]["cyc_min"]
        V["per_pla_%d" % n] = cyc[(0, 4, n)]["per_min"]
        V["cyc_iexp_%d" % n] = cyc[(1, 4, n)]["cyc_min"]
        V["cyc_on_%d" % n] = cyc[(3, 4, n)]["cyc_min"]
        V["per_on_%d" % n] = cyc[(3, 4, n)]["per_min"]
    for n in (8, 49, 64, 128, 256):
        V["cyc_v2d_%d" % n] = cyc[(2, 2, n)]["cyc_min"]
        V["per_v2d_%d" % n] = cyc[(2, 2, n)]["per_min"]
        V["cyc_v2d1_%d" % n] = cyc[(2, 1, n)]["cyc_min"]
        V["per_v2d1_%d" % n] = cyc[(2, 1, n)]["per_min"]
        V["cyc_v2n_%d" % n] = cyc[(4, 2, n)]["cyc_min"]
        V["per_v2n_%d" % n] = cyc[(4, 2, n)]["per_min"]
        V["cyc_v2n1_%d" % n] = cyc[(4, 1, n)]["cyc_min"]
        V["per_v2n1_%d" % n] = cyc[(4, 1, n)]["per_min"]
    c128 = cyc[(0, 4, 128)]
    for s in ("s_load", "s_max", "s_exp", "s_sum", "s_recip", "s_out"):
        V[s + "_128"] = c128[s]
    V["s_recip_v2"] = cyc[(2, 2, 128)]["s_recip"]
    V["s_recip_v2_it1"] = cyc[(2, 1, 128)]["s_recip"]
    V["cyc_const_pla"] = str(int(c128["cyc_min"]) - 3 * 128)
    V["cyc_const_iexp"] = str(int(cyc[(1, 4, 128)]["cyc_min"]) - 3 * 128)
    V["cyc_const_v2d"] = str(int(cyc[(2, 2, 128)]["cyc_min"]) - 3 * 128)
    V["cyc_const_v2d1"] = str(int(cyc[(2, 1, 128)]["cyc_min"]) - 3 * 128)
    V["cyc_const_v2n"] = str(int(cyc[(4, 2, 128)]["cyc_min"]) - 2 * 128)
    V["cyc_const_v2n1"] = str(int(cyc[(4, 1, 128)]["cyc_min"]) - 2 * 128)
    V["v2d_save_8"] = "%.1f%%" % (100 * (1 - int(V["per_v2d_8"]) / int(V["per_pla_8"])))
    V["v2d1_save_8"] = "%.1f%%" % (100 * (1 - int(V["per_v2d1_8"]) / int(V["per_pla_8"])))
    V["v2d_save_128"] = "%.1f%%" % (100 * (1 - int(V["per_v2d_128"]) / int(V["per_pla_128"])))
    V["v2n_save_8"] = "%.1f%%" % (100 * (1 - int(V["per_v2n_8"]) / int(V["per_pla_8"])))
    V["v2n1_save_8"] = "%.1f%%" % (100 * (1 - int(V["per_v2n1_8"]) / int(V["per_pla_8"])))
    V["v2n_save_128"] = "%.1f%%" % (100 * (1 - int(V["per_v2n_128"]) / int(V["per_pla_128"])))
    V["v2n1_save_128"] = "%.1f%%" % (100 * (1 - int(V["per_v2n1_128"]) / int(V["per_pla_128"])))
    V["v2n_gain_128"] = "%.2f" % (int(V["per_pla_128"]) / int(V["per_v2n_128"]))
    V["v2n1_gain_128"] = "%.2f" % (int(V["per_pla_128"]) / int(V["per_v2n1_128"]))
    V["on_save_128"] = "%.1f%%" % (100 * (1 - int(V["per_on_128"]) / int(V["per_pla_128"])))
    V["on_gain_128"] = "%.2f" % (int(V["per_pla_128"]) / int(V["per_on_128"]))

    # ---------------- synthesis
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    f = syn["full"]
    V["fpga_part"] = f.get("part", FPGA_PART)
    V["fpga_family"] = part_family(V["fpga_part"])
    V.update(lut=f["lut"], lutram=f["lut_mem"], ff=f["ff"], dsp=f["dsp"], bram=f["bram_tile"],
             wns="%+.3f" % float(f["wns_ns"]), whs="%+.3f" % float(f["whs_ns"]),
             int_wns="%+.3f" % float(f["int_wns_ns"]),
             int_fmax=("" if not f.get("int_fmax_mhz") else "%.1f" % float(f["int_fmax_mhz"])),
             p_total=f["p_total_w"], p_dyn=f["p_dynamic_w"], p_static=f["p_static_w"],
             fail_ep=f["fail_endpoints"])

    met_full = [r for r in syn.values() if r["variant"] in ("full", "full_p4p0", "full_p3p5", "full_p3p0") and r["ok"] == "True"]
    best = min(met_full, key=lambda r: float(r["period_ns"]))
    V["fmax_met"] = "%.0f" % (1000.0 / float(best["period_ns"]))
    V["fmax_met_period"] = "%.1f" % float(best["period_ns"])
    V["fmax_met_wns"] = "%+.3f" % float(best["wns_ns"])

    for var, tag in (("pla_h1", "h1"), ("pla_h0p5", "h05"), ("pla_h0p25", "h025"), ("pla_h0p125", "h0125"),
                     ("iexp", "iexp"), ("full_online", "on"), ("pla_h0p5_nodsp", "nd_pla"), ("iexp_nodsp", "nd_iexp"),
                     ("v2_direct_seed2", "v2d"), ("v2_direct_mask", "v2dm"),
                     ("v2_online_nat", "v2n"), ("v2_online_nat_mask", "v2nm"),
                     ("v2_full", "v2f"), ("v2_full_mask", "v2fm"),
                     ("v2_direct_p4p0", "v2d4"), ("v2_online_nat_p4p0", "v2n4")):
        if var in syn:
            s = syn[var]
            V["lut_" + tag] = s["lut"]
            V["ff_" + tag] = s["ff"]
            V["dsp_" + tag] = s["dsp"]
            V["bram_" + tag] = s["bram_tile"]
            V["wns_" + tag] = "%+.3f" % float(s["wns_ns"])
            V["int_wns_" + tag] = "%+.3f" % float(s["int_wns_ns"]) if s.get("int_wns_ns") else "-"
            V["int_fmax_" + tag] = "%.1f" % float(s["int_fmax_mhz"]) if s.get("int_fmax_mhz") else "-"
            V["ptot_" + tag] = s["p_total_w"]
            V["pdyn_" + tag] = s["p_dynamic_w"]
            V["ok_" + tag] = "收敛(MET)" if s["ok"] == "True" else "违例(VIOLATED)"
            V["fail_" + tag] = s["fail_endpoints"]
            V["nonout_fail_" + tag] = s["non_out_fail_endpoints"]

    for var, tag in (("full_p4p0", "p4p0"), ("full_p3p5", "p3p5"), ("full_p3p0", "p3p0")):
        if var in syn:
            s = syn[var]
            V[tag + "_wns"] = "%+.3f" % float(s["wns_ns"])
            V[tag + "_int_wns"] = "%+.3f" % float(s["int_wns_ns"])
            V[tag + "_ep"] = s["fail_endpoints"]
            V[tag + "_nonout_ep"] = s["non_out_fail_endpoints"]
            V[tag + "_ok"] = "无违例" if s["ok"] == "True" else "%s 个端点违例（其中 %s 个非输出端点）" % (
                s["fail_endpoints"], s["non_out_fail_endpoints"])

    V["v2d_lut_save"] = "%.1f%%" % (100 * (1 - int(syn["v2_direct_seed2"]["lut"]) / int(f["lut"])))
    V["v2d_ff_save"] = "%.1f%%" % (100 * (1 - int(syn["v2_direct_seed2"]["ff"]) / int(f["ff"])))
    V["v2d_dyn_save"] = "%.1f%%" % (100 * (1 - float(syn["v2_direct_seed2"]["p_dynamic_w"]) / float(f["p_dynamic_w"])))
    V["d_lut_v2d_vs_h0125"] = str(int(syn["v2_direct_seed2"]["lut"]) - int(syn["pla_h0p125"]["lut"]))
    V["d_ff_v2d_vs_h0125"] = str(int(syn["pla_h0p125"]["ff"]) - int(syn["v2_direct_seed2"]["ff"]))
    V["v2d_save_cyc_8"] = str(int(V["per_pla_8"]) - int(V["per_v2d_8"]))
    V["v2d_save_cyc_128"] = str(int(V["per_pla_128"]) - int(V["per_v2d_128"]))
    V["d_lut_iexp_vs_h0125"] = str(int(syn["iexp"]["lut"]) - int(syn["pla_h0p125"]["lut"]))
    V["d_lut_h0125_vs_h025"] = str(int(syn["pla_h0p125"]["lut"]) - int(syn["pla_h0p25"]["lut"]))
    V["d_on_lut"] = str(int(syn["full_online"]["lut"]) - int(f["lut"]))
    V["d_on_ff"] = str(int(syn["full_online"]["ff"]) - int(f["ff"]))

    V["d_lut_v2dm"] = "%+d" % (int(syn["v2_direct_mask"]["lut"]) - int(syn["v2_direct_seed2"]["lut"]))
    V["d_ff_v2dm"] = "%+d" % (int(syn["v2_direct_mask"]["ff"]) - int(syn["v2_direct_seed2"]["ff"]))
    V["d_lut_v2nm"] = "%+d" % (int(syn["v2_online_nat_mask"]["lut"]) - int(syn["v2_online_nat"]["lut"]))
    V["d_ff_v2nm"] = "%+d" % (int(syn["v2_online_nat_mask"]["ff"]) - int(syn["v2_online_nat"]["ff"]))

    # ---------------- SAIF power (all 7 post-route netlists, 22 workloads)
    def _load_pw(fname):
        p = os.path.join(RES_DIR, fname)
        if not os.path.exists(p):
            sys.exit("missing required SAIF power summary: " + p)
        return {r["workload"]: r for r in read_csv(p)}
    pw_full = _load_pw("power_saif.csv")
    pw_on = _load_pw("power_saif_full_online.csv")
    pw_v2d = _load_pw("power_saif_v2_direct_seed2.csv")
    pw_v2dm = _load_pw("power_saif_v2_direct_mask.csv")
    pw_v2n = _load_pw("power_saif_v2_online_nat.csv")
    pw_v2nm = _load_pw("power_saif_v2_online_nat_mask.csv")
    pw_v2f = _load_pw("power_saif_v2_full.csv")
    all_pw = (list(pw_full.values()) + list(pw_on.values()) + list(pw_v2d.values()) +
              list(pw_v2dm.values()) + list(pw_v2n.values()) + list(pw_v2nm.values()) + list(pw_v2f.values()))
    V["saif_h0125_dyn"] = pw_full["pla_n128_h0125"]["p_dynamic_w"]
    V["saif_h0125_tot"] = pw_full["pla_n128_h0125"]["p_total_w"]
    V["saif_h025_dyn"] = pw_full["pla_n128_h025"]["p_dynamic_w"]
    V["saif_v2d_dyn_128"] = pw_v2d["v2_dlut_n128"]["p_dynamic_w"]
    V["saif_v2d_tot_128"] = pw_v2d["v2_dlut_n128"]["p_total_w"]
    V["saif_v2d_match"] = pw_v2d["v2_dlut_n128"]["saif_matched"]
    V["saif_v2dm_dyn"] = pw_v2dm["v2_dlut_mask128"]["p_dynamic_w"] if "v2_dlut_mask128" in pw_v2dm else "-"
    V["saif_v2nm_dyn"] = pw_v2nm["v2_nat_mask128"]["p_dynamic_w"] if "v2_nat_mask128" in pw_v2nm else "-"
    V["saif_v2d_vs_h0125_save"] = "%.1f%%" % (
        100 * (1 - float(pw_v2d["v2_dlut_n128"]["p_dynamic_w"]) / float(pw_full["pla_n128_h0125"]["p_dynamic_w"]))
    )
    V["saif_v2n_dyn_128"] = pw_v2n["v2_nat_n128"]["p_dynamic_w"]
    V["saif_v2n_tot_128"] = pw_v2n["v2_nat_n128"]["p_total_w"]
    V["saif_v2n_match"] = pw_v2n["v2_nat_n128"]["saif_matched"]
    V["saif_on_dyn_128"] = pw_on["online_n128"]["p_dynamic_w"]
    V["gate_loads"] = str(len(all_pw))
    V["gate_frames"] = str(sum(int(r["frames"]) for r in all_pw))
    V["gate_ok"] = "全部 bit-exact" if all(r["gate_sim"] == "PASS" for r in all_pw) else "存在失败"

    # ---------------- perf/energy
    m = load_json(os.path.join(RES_DIR, "metrics.json"))
    by_mn = {(r["mode"], r["iters"], r["n"]): r for r in m["rows"]}
    r_pla = by_mn[(0, 4, 128)]
    r_v2d = by_mn[(2, 2, 128)]
    r_v2n = by_mn[(4, 2, 128)]
    r_v2n256 = by_mn[(4, 2, 256)]
    r_v2n1 = by_mn[(4, 1, 128)]
    r_v2n1_256 = by_mn[(4, 1, 256)]
    V.update(
        melem_pla_128="%.1f" % r_pla["melem_s"], gops_pla_128="%.3f" % r_pla["gops"],
        pj_pla_tot="%.0f" % r_pla["pj_op_total"], pj_pla_dyn="%.0f" % r_pla["pj_op_dyn"],
        gopsw_pla_tot="%.2f" % r_pla["gops_w_total"], gopsw_pla_dyn="%.1f" % r_pla["gops_w_dyn"],
        melem_v2d_128="%.1f" % r_v2d["melem_s"], gops_v2d_128="%.3f" % r_v2d["gops"],
        pj_v2d_tot="%.0f" % r_v2d["pj_op_total"], pj_v2d_dyn="%.0f" % r_v2d["pj_op_dyn"],
        gopsw_v2d_tot="%.2f" % r_v2d["gops_w_total"], gopsw_v2d_dyn="%.1f" % r_v2d["gops_w_dyn"],
        melem_v2n_128="%.1f" % r_v2n["melem_s"], gops_v2n_128="%.3f" % r_v2n["gops"],
        melem_v2n_256="%.1f" % r_v2n256["melem_s"],
        melem_v2n1_128="%.1f" % r_v2n1["melem_s"], melem_v2n1_256="%.1f" % r_v2n1_256["melem_s"],
        pj_v2n_tot="%.0f" % r_v2n["pj_op_total"], pj_v2n_dyn="%.0f" % r_v2n["pj_op_dyn"],
        gopsw_v2n_tot="%.2f" % r_v2n["gops_w_total"], gopsw_v2n_dyn="%.1f" % r_v2n["gops_w_dyn"],
    )

    # ---------------- CPU baseline
    cpu = load_json(os.path.join(RES_DIR, "cpu_baseline.json"))
    cr = {(r["impl"], r["n"]): r for r in cpu["rows"]}
    V["cpu_name"] = cpu["info"]["cpu"]
    V["cpu_numpy"] = cpu["info"]["numpy"]
    V["cpu_w"] = "%.0f" % m["cpu_power_assumed_w"]
    for impl, tag in (("fp32", "fp32"), ("fixed_fp32", "fixed"), ("golden_int", "int"), ("v2_dlut_int", "v2int")):
        V["cpu_%s_128" % tag] = "%.1f" % (cr[(impl, 128)]["elem_per_s"] / 1e6)
        V["cpu_%s_128_med" % tag] = "%.1f" % cr[(impl, 128)]["melem_median"]
        V["cpu_%s_ns" % tag] = "%.2f" % cr[(impl, 128)]["ns_per_elem"]
    V["v2n_vs_fixed"] = "%.1f" % (r_v2n["melem_s"] * 1e6 / cr[("fixed_fp32", 128)]["elem_per_s"])
    V["v2n_vs_int"] = "%.1f" % (r_v2n["melem_s"] * 1e6 / cr[("golden_int", 128)]["elem_per_s"])
    V["v2n_vs_v2int"] = "%.2f" % (r_v2n["melem_s"] * 1e6 / cr[("v2_dlut_int", 128)]["elem_per_s"])
    V["v2n_vs_fp32"] = "%.2f" % (r_v2n["melem_s"] * 1e6 / cr[("fp32", 128)]["elem_per_s"])
    g = cpu.get("gemm", {})
    V["gemm_ns"] = "%.4f" % g.get("ns_per_mac", float("nan"))
    V["gemm_ratio"] = "%.0f" % (cr[("fp32", 128)]["ns_per_elem"] / g["ns_per_mac"]) if g else "nan"
    V["gemm_dk64"] = "%.2f" % (64 * g["ns_per_mac"]) if g else "nan"

    # ---------------- sweep & online_eval
    sw = read_csv(os.path.join(RES_DIR, "sweep_golden.csv"))

    def worst_sw(route, it, key="max_abs", fn=max):
        return fn(float(r[key]) for r in sw if r["route"] == route and int(r["iters"]) == it)

    for route, it, tag in (("PLA h=1", 4, "h1"), ("PLA h=0.5", 4, "h05"), ("PLA h=0.25", 4, "h025"),
                           ("PLA h=0.125", 4, "h0125"), ("i-exp", 4, "iexp"),
                           ("v2 Direct 95-LUT", 2, "v2d"), ("v2 Online 自然底", 2, "v2n")):
        e = worst_sw(route, it)
        V["err_%s_lsb" % tag] = "%.2f" % (e / LSB)
    V["top1_tie_min"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in sw if int(r["iters"]) in (2, 4)))
    V["sweep_trials"] = sw[0]["vectors"]
    kp = read_csv(os.path.join(RES_DIR, "sweep_rtl_keypoints.csv"))
    V["kp_groups"] = str(len(kp))
    V["kp_ok"] = "全部一致" if kp and all(r["bit_exact"] == "True" and r["same_metrics"] == "True" for r in kp) else "存在不一致"

    oe_nat = read_csv(os.path.join(RES_DIR, "online_nat_eval.csv"))
    V["v2n_err_lsb"] = "%.2f" % max(float(r["max_lsb"]) for r in oe_nat)
    V["v2n_top1_tie"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in oe_nat))
    oe_b2 = read_csv(os.path.join(RES_DIR, "online_eval.csv"))
    V["on_b2_vs_be"] = "%.3f" % max(float(r["base2_vs_base_e"]) for r in oe_b2)

    # ---------------- what-if tree
    wt = {r["case"]: r for r in read_csv(os.path.join(RES_DIR, "whatif_tree.csv"))}
    V.update(tree_max_lut=wt["whatif_max_tree"]["lut"], tree_max_ff=wt["whatif_max_tree"]["ff"],
             tree_sum_lut=wt["whatif_sum_tree"]["lut"], tree_sum_ff=wt["whatif_sum_tree"]["ff"])

    # ---------------- failure history (F1 legacy + F6 v2)
    f1 = kv_file(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "summary.txt"))
    u1 = read_text(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "util_route.rpt"))

    def grab(pat):
        mm = re.search(r"\|\s*" + pat + r"\s*\|\s*([\d,]+)\s*\|", u1)
        return mm.group(1) if mm else "?"
    V.update(f1_wns=f1["wns_ns"], f1_ep=f1["tns_failing_endpoints"], f1_delay=f1["wns_datapath_delay"],
             f1_levels=f1["wns_logic_levels"], f1_lut=grab("Slice LUTs"), f1_ff=grab("Slice Registers"), f1_dsp=grab("DSPs"))
    f6_dir = os.path.join(LOG_DIR, "failures", "F6_v2_timing_closure")
    for var, tag in (("v2_direct_seed2", "f6d"), ("v2_online_nat", "f6n"), ("v2_full", "f6f")):
        b = kv_file(os.path.join(f6_dir, var + "_before_summary.txt"))
        a = kv_file(os.path.join(f6_dir, var + "_after_summary.txt"))
        V[tag + "_wns_b"] = "%+.3f" % float(b["wns_ns"])
        V[tag + "_ep_b"] = b["tns_failing_endpoints"]
        V[tag + "_wns_a"] = "%+.3f" % float(a["wns_ns"])
        V[tag + "_int_a"] = "%+.3f" % float(a["int_wns_ns"])
        V[tag + "_ep_a"] = a["tns_failing_endpoints"]
        V["f6_part"] = b.get("part", "xc7a100tcsg324-1")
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
    out = re.sub(r"\{\{([^{}]+)\}\}", sub, template)
    leftover = re.findall(r"\{\{[^{}]*\}\}", out)
    if leftover:
        sys.exit("unresolved template placeholders remain: %s" % leftover[:5])
    return out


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
