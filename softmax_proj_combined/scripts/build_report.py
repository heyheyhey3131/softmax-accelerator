#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_report.py —— 由模板 + 全量实测结果文件自动填充生成 report/report.md 与 report/report.docx。

fail-fast：任何占位符缺失、任何关键结果缺失或未通过门禁、或结果不属于同一批（回归用的源文件哈希、
各变体 build_manifest、功耗结果记录的 DCP/网表哈希、工具日志头版本彼此不一致）都直接报错退出，
不生成报告。模板里依赖数据关系的固定措辞（例如“少 1 个 DSP”“未通过 250 MHz”）也在这里核对。

  python scripts/build_report.py            # 正式生成（全部检查）
  python scripts/build_report.py --draft    # 开发用：一致性检查降级为警告，输出 report_draft.*，不覆盖正式报告
"""
import json
import os
import re
import sys
import time

import numpy as np

from common import (FPGA_PART, LOG_DIR, RES_DIR, ROOT, RTL_DIR, SIM_DIR, digest_of, part_family, read_csv, read_text,
                    sha256_dir, source_hashes)
import golden_model as gm
import make_tables
import md2docx
import run_synth

REPORT_DIR = os.path.join(ROOT, "report")
LSB = 1.0 / 256.0
MEMBERS_JSON = os.path.join(REPORT_DIR, "members.json")
NAME_PH = "（填写）"
SID_PH = "（11 位学号）"
CONTRIB_PH = "（提交前填写：负责的架构决策 / RTL 模块 / 验证 / 实验 / 报告章节）"
# default-build regression scale of the previous full batch (commit 97bb380); it must not shrink
BASELINE_VECTORS = 173520
BASELINE_ELEMS = 19439503
PREV_HASHES = os.path.join(LOG_DIR, "history", "regression_hashes_97bb380.txt")
DRAFT = False


def need(cond, msg, batch=False):
    """Abort unless cond holds.  batch=True marks same-batch consistency checks (warnings in --draft)."""
    if cond:
        return
    if batch and DRAFT:
        print("[report] DRAFT warning: " + msg)
        return
    sys.exit("[report] FAIL-FAST: " + msg)


def load_json(path):
    need(os.path.exists(path), "missing result file " + os.path.relpath(path, ROOT))
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def load_csv(name):
    path = os.path.join(RES_DIR, name)
    rows = read_csv(path)
    need(rows, "missing or empty result file results/" + name)
    return rows


def kv_file(path):
    return dict(line.strip().split("=", 1) for line in read_text(path).splitlines() if "=" in line)


def load_members():
    empty = [{"name": "", "sid": "", "contrib": ""} for _ in range(4)]
    if not os.path.exists(MEMBERS_JSON):
        return empty
    with open(MEMBERS_JSON, "r", encoding="utf-8") as f:
        data = json.load(f)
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
    full = os.path.join(ROOT, path)
    need(os.path.exists(full), "missing include " + path)
    text = read_text(full)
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


def hash_entries(path):
    out = {}
    for line in read_text(path).splitlines():
        if line and not line.startswith("#"):
            h, rel = line.split(None, 1)
            out[rel.strip()] = h
    return out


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
    need(reg["ok"], "results/regression.json reports a failed regression")
    need(not reg.get("quick") and not reg.get("partial"),
         "results/regression.json comes from a --quick / --groups / --skip-unit run, not the full regression", batch=True)
    need(all(g["sim_ok"] and g["py_ok"] and g["x_ok"] for g in reg["groups"]), "a regression group did not pass")
    need(all(u["ok"] for u in reg["unit"].values()) and len(reg["unit"]) >= 4, "unit tests missing or failed")
    src = source_hashes()
    need(reg.get("src_hashes") == {k: src[k] for k in ("rtl", "tb", "model")},
         "the regression was run on different rtl/tb/model sources than the ones on disk (stale regression)", batch=True)
    base_g = [g for g in reg["groups"] if not g["is_top1"]]
    top1_g = [g for g in reg["groups"] if g["is_top1"]]
    need(len(top1_g) >= 4, "EN_TOP1 regression groups missing", batch=True)
    need(all(g["py_strict_miss"] == 0 and int(g["tb"].get("top1_miss", -1)) == 0 for g in top1_g),
         "an EN_TOP1 group misses strict top-1")
    need(reg.get("base_vectors", 0) >= BASELINE_VECTORS and reg.get("base_elems", 0) >= BASELINE_ELEMS,
         "default-build regression scale shrank below the previous batch (%d vectors / %d elements)"
         % (BASELINE_VECTORS, BASELINE_ELEMS), batch=True)
    V["vivado_ver"] = reg.get("vivado_ver")
    V["vivado_build"] = reg.get("vivado_build")
    need(V["vivado_ver"] and V["vivado_ver"] != "unknown", "no tool banner recorded in regression.json")
    V["reg_ok"] = "全部通过"
    V["reg_vectors"] = "{:,}".format(reg["vectors"])
    V["reg_elems"] = "{:,}".format(reg["elems"])
    V["reg_minutes"] = "%.1f" % (reg["wall_seconds"] / 60.0)
    V["reg_groups"] = str(len(reg["groups"]))
    V["reg_base_groups"] = str(len(base_g))
    V["reg_top1_groups"] = str(len(top1_g))
    V["reg_units"] = str(len(reg["unit"]))
    V["reg_base_vectors"] = "{:,}".format(reg["base_vectors"])
    V["reg_base_elems"] = "{:,}".format(reg["base_elems"])
    V["reg_top1_vectors"] = "{:,}".format(reg["top1_vectors"])
    V["reg_top1_elems"] = "{:,}".format(reg["top1_elems"])
    V["strict_miss_base"] = "{:,}".format(sum(g["py_strict_miss"] for g in base_g))
    need(sum(g["py_strict_miss"] for g in base_g) > 0,
         "the template states that the default build misses strict top-1, but the regression shows no miss")
    V["top1_fix_rows"] = "{:,}".format(sum(g["t1_fix_rows"] for g in top1_g))
    V["reg_mode"] = "quick（冒烟）" if reg.get("quick") else "full（完整）"
    cov = reg["cover"]
    for k in ("clamp_events", "sat_events", "prot_events", "prot_events_mask", "mask_events", "allmask_frames",
              "nr_checks", "online_renorm_events", "online_nat_renorm_events", "online_nat_renorm_max_shift",
              "t1_frames", "t1_raise", "t1_lower"):
        V["cov_" + k] = "{:,}".format(cov.get(k, 0))
    need(cov.get("t1_k_errs", 1) == 0, "pilot / maximum code mismatch reported by the TB")

    # raw-output hashes of the default-build groups vs the previous batch (same stimulus, same RTL outputs)
    need(os.path.exists(PREV_HASHES), "missing " + os.path.relpath(PREV_HASHES, ROOT))
    prev = {k: v for k, v in hash_entries(PREV_HASHES).items() if not k.endswith("sim.log")}
    cur = hash_entries(os.path.join(RES_DIR, "regression_hashes.txt"))
    same = sum(1 for k, v in prev.items() if cur.get(k) == v)
    V["hash_same"], V["hash_cmp"] = str(same), str(len(prev))
    need(same == len(prev), "stim/rtl_out hashes of the default-build groups differ from the previous batch "
                            "(%d of %d equal): EN_TOP1=0 behaviour changed" % (same, len(prev)), batch=True)

    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in load_csv("cycles.csv")}
    cyc_t1 = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in load_csv("cycles_top1.csv")}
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
        V["per_v2dt_%d" % n] = cyc_t1[(2, 2, n)]["per_min"]
        V["per_v2nt_%d" % n] = cyc_t1[(4, 2, n)]["per_min"]
        need(int(cyc_t1[(2, 2, n)]["per_min"]) == int(cyc[(2, 2, n)]["per_min"]) + 2 and
             int(cyc_t1[(4, 2, n)]["per_min"]) == int(cyc[(4, 2, n)]["per_min"]) + 2,
             "EN_TOP1 does not cost exactly 2 cycles per frame at N=%d (template says +2)" % n)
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
    mlog = read_text(os.path.join(SIM_DIR, "top_v2_mask", "sim.log"))
    mm = re.search(r"^CYC mode=3 iters=2 len=128 .*?per_min=(\d+) per_max=(\d+)", mlog, re.M)
    need(mm, "no N=128 natural-base masked period in sim/top_v2_mask/sim.log")
    V["per_v2mask_nat_128"] = mm.group(1) if mm.group(1) == mm.group(2) else "%s..%s" % mm.groups()

    # the tie-collapse example of 4.6, computed from the untouched course golden
    v_tie = np.full(256, -1, dtype=np.int64)
    v_tie[1] = 0
    fp_tie = gm.softmax_fp32(v_tie / gm.S_IN) * 256.0
    out_tie = gm.softmax_fixed(v_tie, "pla", 0.125, 4)
    need(len(set(out_tie.tolist())) == 1 and int(np.argmax(out_tie)) != 1,
         "golden_model no longer collapses the N=256 tie example")
    V["tie_pm"] = "%.4f" % fp_tie[1]
    V["tie_pi"] = "%.4f" % fp_tie[0]
    V["tie_code"] = str(int(out_tie[0]))
    V["tie_argmax"] = str(int(np.argmax(out_tie)))

    # ---------------- synthesis
    syn = {r["variant"]: r for r in load_csv("synth_summary.csv")}
    need(all(v in syn for v in run_synth.VARIANTS), "synth_summary.csv lacks variants: %s" %
         [v for v in run_synth.VARIANTS if v not in syn])
    need(all(syn[v]["ok"] == "True" for v in run_synth.MUST_MET),
         "must-meet variants violate timing: %s" % [v for v in run_synth.MUST_MET if syn[v]["ok"] != "True"])
    need(all(r["constraint_ok"] == "True" for r in syn.values()), "a variant has constraint / CRITICAL WARNING issues")
    rtl_digest = digest_of(sha256_dir(RTL_DIR, (".v",)))
    need(all(r["manifest_ok"] == "True" and r["rtl_digest"] == rtl_digest for r in syn.values()),
         "syn/*/build_manifest.json missing or built from a different RTL snapshot: %s" %
         [r["variant"] for r in syn.values() if r["manifest_ok"] != "True" or r["rtl_digest"] != rtl_digest], batch=True)
    need({(r["vivado_ver"], r["vivado_build"]) for r in syn.values()} == {(V["vivado_ver"], V["vivado_build"])},
         "synthesis tool banner differs from the simulator banner", batch=True)
    V["rtl_files"] = str(len(sha256_dir(RTL_DIR, (".v",))))
    V["syn_variants"] = str(len(syn))
    V["syn_met"] = str(sum(1 for r in syn.values() if r["ok"] == "True"))
    V["syn_must"] = str(len(run_synth.MUST_MET))
    V["syn_retries_total"] = str(sum(max(0, int(r.get("attempts") or 1) - 1) for r in syn.values()))
    f = syn["full"]
    V["fpga_part"] = f.get("part", FPGA_PART)
    V["fpga_family"] = part_family(V["fpga_part"])
    V.update(lut=f["lut"], lutram=f["lut_mem"], ff=f["ff"], dsp=f["dsp"], bram=f["bram_tile"],
             wns="%+.3f" % float(f["wns_ns"]), whs="%+.3f" % float(f["whs_ns"]),
             int_wns="%+.3f" % float(f["int_wns_ns"]),
             int_fmax=("" if not f.get("int_fmax_est_mhz") else "%.1f" % float(f["int_fmax_est_mhz"])),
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
                     ("v2_direct_p4p0", "v2d4"), ("v2_online_nat_p4p0", "v2n4"),
                     ("v2_direct_top1", "v2dt"), ("v2_online_nat_top1", "v2nt"), ("full_top1", "ft"),
                     ("v2_full_mask_top1", "v2fmt")):
        s = syn[var]
        V["lut_" + tag] = s["lut"]
        V["ff_" + tag] = s["ff"]
        V["dsp_" + tag] = s["dsp"]
        V["bram_" + tag] = s["bram_tile"]
        V["wns_" + tag] = "%+.3f" % float(s["wns_ns"])
        V["int_wns_" + tag] = "%+.3f" % float(s["int_wns_ns"]) if s.get("int_wns_ns") else "-"
        V["int_fmax_" + tag] = "%.1f" % float(s["int_fmax_est_mhz"]) if s.get("int_fmax_est_mhz") else "-"
        V["ptot_" + tag] = s["p_total_w"]
        V["pdyn_" + tag] = s["p_dynamic_w"]
        V["ok_" + tag] = "收敛(MET)" if s["ok"] == "True" else "违例(VIOLATED)"
        V["fail_" + tag] = s["fail_endpoints"]
        V["nonout_fail_" + tag] = s["non_out_fail_endpoints"]
    bad4 = [v for v in ("v2_direct_p4p0", "v2_online_nat_p4p0") if syn[v]["ok"] != "True"]
    V["v2_p4p0_note"] = ("**v2 两个变体都不能声称通过 250 MHz**" if len(bad4) == 2 else
                         "**`%s` 不能声称通过 250 MHz**" % bad4[0] if bad4 else "两个变体在本批均收敛于 4.0 ns")

    for var, tag in (("full_p4p0", "p4p0"), ("full_p3p5", "p3p5"), ("full_p3p0", "p3p0")):
        s = syn[var]
        V[tag + "_wns"] = "%+.3f" % float(s["wns_ns"])
        V[tag + "_int_wns"] = "%+.3f" % float(s["int_wns_ns"])
        V[tag + "_ep"] = s["fail_endpoints"]
        V[tag + "_nonout_ep"] = s["non_out_fail_endpoints"]
        V[tag + "_ok"] = "无违例" if s["ok"] == "True" else "%s 个端点违例（其中 %s 个非输出端点）" % (
            s["fail_endpoints"], s["non_out_fail_endpoints"])

    def li(v, k):
        return int(syn[v][k])
    V["v2d_lut_save"] = "%.1f%%" % (100 * (1 - li("v2_direct_seed2", "lut") / li("full", "lut")))
    V["v2d_ff_save"] = "%.1f%%" % (100 * (1 - li("v2_direct_seed2", "ff") / li("full", "ff")))
    V["v2d_dyn_save"] = "%.1f%%" % (100 * (1 - float(syn["v2_direct_seed2"]["p_dynamic_w"]) / float(f["p_dynamic_w"])))
    V["d_lut_v2d_vs_h0125"] = str(li("v2_direct_seed2", "lut") - li("pla_h0p125", "lut"))
    V["d_ff_v2d_vs_h0125"] = str(li("pla_h0p125", "ff") - li("v2_direct_seed2", "ff"))
    V["v2d_save_cyc_8"] = str(int(V["per_pla_8"]) - int(V["per_v2d_8"]))
    V["v2d_save_cyc_128"] = str(int(V["per_pla_128"]) - int(V["per_v2d_128"]))
    V["d_lut_iexp_vs_h0125"] = str(li("iexp", "lut") - li("pla_h0p125", "lut"))
    V["d_lut_h0125_vs_h025"] = str(li("pla_h0p125", "lut") - li("pla_h0p25", "lut"))
    V["d_on_lut"] = str(li("full_online", "lut") - li("full", "lut"))
    V["d_on_ff"] = str(li("full_online", "ff") - li("full", "ff"))
    for tag, a, b in (("v2dm", "v2_direct_mask", "v2_direct_seed2"), ("v2nm", "v2_online_nat_mask", "v2_online_nat"),
                      ("v2dt", "v2_direct_top1", "v2_direct_seed2"), ("v2nt", "v2_online_nat_top1", "v2_online_nat"),
                      ("ft", "full_top1", "full"), ("v2fmt", "v2_full_mask_top1", "v2_full_mask")):
        V["d_lut_" + tag] = "%+d" % (li(a, "lut") - li(b, "lut"))
        V["d_ff_" + tag] = "%+d" % (li(a, "ff") - li(b, "ff"))
    # fixed wording of the template that depends on data relations
    need(li("v2_direct_seed2", "dsp") == li("full", "dsp") - 1 == li("pla_h0p125", "dsp") - 1
         and li("v2_online_nat", "dsp") == li("full", "dsp") - 1, "template says the v2 variants save one DSP")
    need(li("v2_direct_seed2", "lut") > li("pla_h0p125", "lut") and li("v2_direct_seed2", "ff") < li("pla_h0p125", "ff"),
         "template says v2_direct_seed2 has more LUT and fewer FF than pla_h0p125")
    need(li("v2_online_nat", "lut") < li("full", "lut") and li("v2_online_nat", "ff") < li("full", "ff")
         and li("v2_full", "lut") > li("full", "lut"), "template wording on v2_online_nat / v2_full vs full")

    # ---------------- SAIF power: every workload, validated against the current checkpoints
    try:
        saif = make_tables.load_all_saif(syn)
    except SystemExit as e:
        saif = None
        need(False, "SAIF results: %s" % e)
    m = load_json(os.path.join(RES_DIR, "metrics.json"))
    need(len(m.get("saif", [])) == len(saif), "metrics.json was not produced from the current SAIF results", batch=True)
    need({(r["vivado_ver"], r["vivado_build"]) for r in saif.values()} == {(V["vivado_ver"], V["vivado_build"])},
         "report_power tool banner differs from the simulator banner", batch=True)

    def sw(wl, key):
        return saif[wl][key]
    V["saif_h0125_dyn"] = sw("pla_n128_h0125", "p_dynamic_w")
    V["saif_h0125_tot"] = sw("pla_n128_h0125", "p_total_w")
    V["saif_h025_dyn"] = sw("pla_n128_h025", "p_dynamic_w")
    V["saif_fix_h0125_dyn"] = sw("pla_h0p125_n128", "p_dynamic_w")
    V["saif_v2d_dyn_128"] = sw("v2_dlut_n128", "p_dynamic_w")
    V["saif_v2d_tot_128"] = sw("v2_dlut_n128", "p_total_w")
    V["saif_v2d_match"] = sw("v2_dlut_n128", "saif_matched")
    V["saif_v2dm_dyn"] = sw("v2_dlut_mask128", "p_dynamic_w")
    V["saif_v2nm_dyn"] = sw("v2_nat_mask128", "p_dynamic_w")
    V["saif_v2dt_dyn"] = sw("v2_dlut_top1_n128", "p_dynamic_w")
    V["saif_v2nt_dyn"] = sw("v2_nat_top1_n128", "p_dynamic_w")
    V["saif_v2d_vs_h0125_save"] = "%.1f%%" % (
        100 * (1 - float(sw("v2_dlut_n128", "p_dynamic_w")) / float(sw("pla_n128_h0125", "p_dynamic_w"))))
    V["saif_v2d_vs_fix_h0125_save"] = "%.1f%%" % (
        100 * (1 - float(sw("v2_dlut_n128", "p_dynamic_w")) / float(sw("pla_h0p125_n128", "p_dynamic_w"))))
    need(float(sw("v2_dlut_n128", "p_dynamic_w")) < float(sw("pla_h0p125_n128", "p_dynamic_w")) and
         float(sw("v2_dlut_n128", "p_dynamic_w")) < float(sw("pla_n128_h0125", "p_dynamic_w")),
         "template says v2_dlut_n128 has lower SAIF dynamic power than both h=0.125 references")
    V["saif_v2n_dyn_128"] = sw("v2_nat_n128", "p_dynamic_w")
    V["saif_v2n_tot_128"] = sw("v2_nat_n128", "p_total_w")
    V["saif_v2n_match"] = sw("v2_nat_n128", "saif_matched")
    V["saif_on_dyn_128"] = sw("online_n128", "p_dynamic_w")
    for tag, wl in (("v2nm", "v2_nat_mask128"), ("v2dm", "v2_dlut_mask128")):
        need(sw(wl, "per_min") == sw(wl, "per_max"), "masked workload %s has a varying period" % wl)
        V["per_%s_gate" % tag] = sw(wl, "per_min")
    e_nm = saif["v2_nat_mask128"]["_e"]
    V.update(pj_v2nm_tot="%.0f" % e_nm["pj_op_total"], gopsw_v2nm_tot="%.2f" % e_nm["gops_w_total"],
             pj_v2nm_dyn="%.0f" % e_nm["pj_op_dyn"], gopsw_v2nm_dyn="%.1f" % e_nm["gops_w_dyn"])
    variants = list(dict.fromkeys(r["variant"] for r in saif.values()))
    V["gate_variants"] = str(len(variants))
    V["gate_variant_list"] = "、".join("`%s`" % v for v in variants)
    V["gate_loads"] = str(len(saif))
    V["gate_frames"] = "{:,}".format(sum(int(r["frames"]) for r in saif.values()))
    V["gate_ok"] = "全部 bit-exact"

    # ---------------- perf/energy
    by_mn = {(r["mode"], r["iters"], r["n"]): r for r in m["rows"] if not r.get("top1")}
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

    # ---------------- CPU baseline (same-algorithm and cross-algorithm ratios kept apart)
    cpu = load_json(os.path.join(RES_DIR, "cpu_baseline.json"))
    cr = {(r["impl"], r["n"]): r for r in cpu["rows"]}
    V["cpu_name"] = cpu["info"]["cpu"]
    V["cpu_numpy"] = cpu["info"]["numpy"]
    V["cpu_w"] = "%.0f" % m["cpu_power_assumed_w"]
    for impl, tag in (("fp32", "fp32"), ("fixed_fp32", "fixed"), ("golden_int", "int"), ("v2_dlut_int", "v2int"),
                      ("v2_nat_int", "natint"), ("v2_nat_int_it1", "natint1")):
        need((impl, 128) in cr, "cpu_baseline.json lacks the %s row" % impl)
        V["cpu_%s_128" % tag] = "%.1f" % (cr[(impl, 128)]["elem_per_s"] / 1e6)
        V["cpu_%s_128_med" % tag] = "%.1f" % cr[(impl, 128)]["melem_median"]
        V["cpu_%s_ns" % tag] = "%.2f" % cr[(impl, 128)]["ns_per_elem"]

    def ratio(hw, impl, spec="%.1f"):
        return spec % (hw["melem_s"] * 1e6 / cr[(impl, 128)]["elem_per_s"])
    V["v2n_vs_natint"] = ratio(r_v2n, "v2_nat_int")
    V["v2n1_vs_natint1"] = ratio(r_v2n1, "v2_nat_int_it1")
    V["v2d_vs_v2int"] = ratio(r_v2d, "v2_dlut_int", "%.2f")
    V["pla_vs_int"] = ratio(r_pla, "golden_int")
    V["v2n_vs_fixed"] = ratio(r_v2n, "fixed_fp32")
    V["v2n_vs_int"] = ratio(r_v2n, "golden_int")
    V["v2n_vs_v2int"] = ratio(r_v2n, "v2_dlut_int", "%.2f")
    V["v2n_vs_fp32"] = ratio(r_v2n, "fp32", "%.2f")
    V["cpu_c_compiler"] = cpu["info"].get("c_compiler", "none")
    need(("c_dlut_o3", 128) in cr and ("c_nat_o3", 128) in cr and ("c_nat_it1_o3", 128) in cr and ("c_fp32_o3", 128) in cr,
         "cpu_baseline.json lacks native C -O3 rows (c_fp32_o3/c_dlut_o3/c_nat_o3/c_nat_it1_o3)")
    for impl, tag in (("c_fp32_o3", "cfp32"), ("c_dlut_o3", "cdlut"), ("c_nat_o3", "cnat"), ("c_nat_it1_o3", "cnat1")):
        V["cpu_%s_128" % tag] = "%.1f" % (cr[(impl, 128)]["elem_per_s"] / 1e6)
        V["cpu_%s_128_med" % tag] = "%.1f" % cr[(impl, 128)]["melem_median"]
    V["v2d_vs_cdlut"] = ratio(r_v2d, "c_dlut_o3", "%.2f")
    V["v2n_vs_cnat"] = ratio(r_v2n, "c_nat_o3", "%.2f")
    V["v2n1_vs_cnat1"] = ratio(r_v2n1, "c_nat_it1_o3", "%.2f")
    # Energy efficiency ratio (vector-less dynamic FPGA vs PBP-assumed native C -O3)
    c_nat_pj = m["cpu_power_assumed_w"] / (cr[("c_nat_o3", 128)]["elem_per_s"] * 4) * 1e12
    c_dlut_pj = m["cpu_power_assumed_w"] / (cr[("c_dlut_o3", 128)]["elem_per_s"] * 4) * 1e12
    V["cpu_cnat_pj"] = "%.0f" % c_nat_pj
    V["cpu_cdlut_pj"] = "%.0f" % c_dlut_pj
    V["v2n_vs_cnat_eff_dyn"] = "%.0f" % (c_nat_pj / r_v2n["pj_op_dyn"])
    V["v2n_vs_cnat_eff_tot"] = "%.0f" % (c_nat_pj / r_v2n["pj_op_total"])
    V["v2d_vs_cdlut_eff_dyn"] = "%.0f" % (c_dlut_pj / r_v2d["pj_op_dyn"])
    V["v2d_vs_cdlut_eff_tot"] = "%.0f" % (c_dlut_pj / r_v2d["pj_op_total"])
    g = cpu.get("gemm", {})
    need(g, "sgemm reference missing in cpu_baseline.json")
    V["gemm_ns"] = "%.4f" % g["ns_per_mac"]
    V["gemm_ratio"] = "%.0f" % (cr[("fp32", 128)]["ns_per_elem"] / g["ns_per_mac"])
    V["gemm_dk64"] = "%.2f" % (64 * g["ns_per_mac"])

    # ---------------- sweep & online_eval
    sw_rows = load_csv("sweep_golden.csv")

    def worst_sw(route, it, key="max_abs", fn=max):
        return fn(float(r[key]) for r in sw_rows if r["route"] == route and int(r["iters"]) == it)

    for route, it, tag in (("PLA h=1", 4, "h1"), ("PLA h=0.5", 4, "h05"), ("PLA h=0.25", 4, "h025"),
                           ("PLA h=0.125", 4, "h0125"), ("i-exp", 4, "iexp"),
                           ("v2 Direct 95-LUT", 2, "v2d"), ("v2 Online 自然底", 2, "v2n")):
        V["err_%s_lsb" % tag] = "%.2f" % (worst_sw(route, it) / LSB)
    V["top1_tie_min"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in sw_rows if int(r["iters"]) in (2, 4)))
    V["sweep_trials"] = sw_rows[0]["vectors"]
    kp = load_csv("sweep_rtl_keypoints.csv")
    need(all(r["bit_exact"] == "True" and r["same_metrics"] == "True" for r in kp), "RTL sweep keypoints disagree")
    V["kp_groups"] = str(len(kp))
    V["kp_ok"] = "全部一致"

    oe_nat = load_csv("online_nat_eval.csv")
    V["v2n_err_lsb"] = "%.2f" % max(float(r["max_lsb"]) for r in oe_nat)
    V["v2n_top1_tie"] = "%.2f%%" % (100 * min(float(r["top1_tie"]) for r in oe_nat))
    oe_b2 = load_csv("online_eval.csv")
    V["on_b2_vs_be"] = "%.3f" % max(float(r["base2_vs_base_e"]) for r in oe_b2)

    # ---------------- limitations: P99 of this batch, PV ordinary vs extreme
    lim = load_csv("limitations.csv")
    p99 = {(int(r["n"]), r["dist"]): float(r["p99_dlut_lsb"]) for r in lim}
    over = [k for k, v in p99.items() if v > 0.5]
    need(over == [(8, "uniform")], "template singles out N=8 uniform as the only P99 > 0.5 LSB group, data says %s" % over)
    rest = [v for k, v in p99.items() if k not in over]
    V["p99_groups"] = str(len(p99))
    V["p99_vectors"] = "{:,}".format(int(lim[0]["vectors"]))
    V["p99_n8_uni"] = "%.3f" % p99[(8, "uniform")]
    V["p99_rest_groups"] = str(len(rest))
    V["p99_rest_min"] = "%.3f" % min(rest)
    V["p99_rest_max"] = "%.3f" % max(rest)
    pv = load_csv("pv_error.csv")
    ordn = [r for r in pv if r["kind"] == "ordinary"]
    ext = [r for r in pv if r["kind"] == "extreme"]
    need(ordn and len(ext) == 1, "pv_error.csv must list ordinary and extreme rows separately")
    V["pv_cos_lo"] = "%.5f" % min(min(float(r["dlut_cos"]), float(r["nat_cos"])) for r in ordn)
    V["pv_cos_hi"] = "%.5f" % max(max(float(r["dlut_cos"]), float(r["nat_cos"])) for r in ordn)
    V["pv_ext_cos"] = "%.4f" % float(ext[0]["dlut_cos"])
    V["pv_ext_l2"] = "%.4f" % float(ext[0]["dlut_rel_l2"])
    adv = {r["name"]: r for r in load_csv("adversarial_check.csv")}
    V["pv_ext_sum"] = "%.4f" % float(adv["adv_n255_sum_max"]["sum_dlut"])

    # ---------------- strict top-1 evaluation (model level)
    t1 = load_json(os.path.join(RES_DIR, "top1_eval.json"))
    need(t1["ok"] and t1["strict_min_B"] == 1.0 and t1["max_lsb_B"] <= 1.0, "top1_eval.py did not pass")
    need(t1["regular_changed_elems_B"] == 0, "scheme B changed elements on the regular distributions")
    V["t1_pre_max"] = "%.5f" % t1["pre_max_lsb"]
    V["t1_reg_rows"] = "{:,}".format(t1["regular_rows_per_config"])
    V["t1_reg_changed"] = str(t1["regular_changed_elems_B"])

    # ---------------- formal bounds & independent axiom check (scripts/verify_bounds.py)
    fb = load_json(os.path.join(RES_DIR, "formal_bounds.json"))
    need(fb.get("top1_independent_rtl", {}).get("available") is True,
         "formal_bounds.json missing independent RTL axiom check on sim/top_top1_*", batch=True)
    gb = fb["global_bounds"]
    V["fb_dens"] = "{:,}".format(fb["denominators_scanned"])
    V["fb_pre_pla"] = "%.5f" % gb["pla_h0125_4nr"]["pre_lsb"]
    V["fb_pre_dlut2"] = "%.5f" % gb["dlut_2nr"]["pre_lsb"]
    V["fb_pre_nat2"] = "%.5f" % gb["nat_2nr"]["pre_lsb"]
    V["fb_pre_nat1"] = "%.5f" % gb["nat_1nr"]["pre_lsb"]
    V["fb_ce1_err"] = "%.4f" % gb["dlut_1nr"]["counterexample"]["dlut_1nr_err"]
    ax = fb["top1_independent_rtl"]
    V["fb_t1_frames"] = "{:,}".format(ax.get("frames", 0))
    V["fb_t1_elems"] = "{:,}".format(ax.get("elems", 0))
    V["fb_t1_worst"] = "%.4f" % ax.get("worst_err_lsb", 0.0)
    p99_f = fb["p99_q08_floor"]
    n8u_f = [r for r in p99_f if r["n"] == 8 and r["dist"] == "uniform"][0]
    V["fb_p99_ideal_n8"] = "%.4f" % n8u_f["p99_ideal"]
    V["fb_p99_sat_n8"] = "%.2f%%" % n8u_f["sat_pct"]
    V["fb_p99_nonsat_max"] = "%.4f" % max(r["p99_nonsat"] for r in p99_f)
    V["fb_p99_pre_max"] = "%.4f" % max(r["p99_pre"] for r in p99_f)
    V["fb_p99_exact_min"] = "%.2f%%" % min(r["exact_match_pct"] for r in p99_f)

    # ---------------- cross-device check (scripts/cross_device_check.py)
    xd = load_json(os.path.join(RES_DIR, "cross_device.json"))
    need(xd.get("rtl_digest") == rtl_digest, "cross_device.json was built from a different RTL snapshot", batch=True)
    xby = {r["variant"]: r for r in xd["rows"]}
    V["xdev_part"] = xd["part"]
    V["xdev_family"] = part_family(xd["part"])
    for vname, tag in (("full", "full"), ("full_p4p0", "full4"), ("v2_direct_seed2", "v2d"),
                       ("v2_direct_p4p0", "v2d4"), ("v2_online_nat", "v2n")):
        xr = xby[vname]
        V["xdev_%s_wns" % tag] = "%+.3f" % float(xr["wns_ns"])
        V["xdev_%s_ok" % tag] = "收敛(MET)" if xr["ok"] else "违例(VIOLATED)"

    # ---------------- what-if tree
    wt = {r["case"]: r for r in load_csv("whatif_tree.csv")}
    V.update(tree_max_lut=wt["whatif_max_tree"]["lut"], tree_max_ff=wt["whatif_max_tree"]["ff"],
             tree_sum_lut=wt["whatif_sum_tree"]["lut"], tree_sum_ff=wt["whatif_sum_tree"]["ff"])

    # ---------------- failure history (F1 legacy + F6 v2): archived evidence, not part of this batch
    f1 = kv_file(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "summary.txt"))
    u1 = read_text(os.path.join(LOG_DIR, "failures", "F1_timing_violation_v1", "util_route.rpt"))

    def grab(pat):
        mm = re.search(r"\|\s*" + pat + r"\s*\|\s*([\d,]+)\s*\|", u1)
        return mm.group(1) if mm else "?"
    V.update(f1_wns=f1["wns_ns"], f1_ep=f1["tns_failing_endpoints"], f1_delay=f1["wns_datapath_delay"],
             f1_levels=f1["wns_logic_levels"], f1_lut=grab("Slice LUTs"), f1_ff=grab("Slice Registers"), f1_dsp=grab("DSPs"))
    f6_dir = os.path.join(LOG_DIR, "failures", "F6_v2_timing_closure")
    f6_tools = set()
    for var, tag in (("v2_direct_seed2", "f6d"), ("v2_online_nat", "f6n"), ("v2_full", "f6f")):
        b = kv_file(os.path.join(f6_dir, var + "_before_summary.txt"))
        a = kv_file(os.path.join(f6_dir, var + "_after_summary.txt"))
        V[tag + "_wns_b"] = "%+.3f" % float(b["wns_ns"])
        V[tag + "_ep_b"] = b["tns_failing_endpoints"]
        V[tag + "_wns_a"] = "%+.3f" % float(a["wns_ns"])
        V[tag + "_int_a"] = "%+.3f" % float(a["int_wns_ns"])
        V[tag + "_ep_a"] = a["tns_failing_endpoints"]
        V["f6_part"] = b.get("part", "xc7a100tcsg324-1")
        for when in ("before", "after"):
            mm = re.search(r"Tool Version\s*:\s*Vivado v\.(\S+)", read_text(os.path.join(f6_dir, "%s_%s_reg2reg.rpt" % (var, when))))
            f6_tools.add(mm.group(1) if mm else None)
    need(len(f6_tools) == 1 and None not in f6_tools, "F6 archive reports do not carry one tool version")
    V["f6_tool"] = f6_tools.pop()
    if V["f6_tool"] == V["vivado_ver"] and V["f6_part"] == V["fpga_part"]:
        V["f6_scope_note"] = (
            "早期开发存档（同为 Vivado %s / `%s`，记录未重定时与单口合并前的失败与首次修复；"
            "本批次在进一步完成 `softmax_recip` 重定时与 `s_axis_tready` 专用寄存后全量重跑）"
            % (V["f6_tool"], V["f6_part"])
        )
    else:
        V["f6_scope_note"] = (
            "历史存档（升级分支在 Vivado %s / `%s` 上的失败与修复；本批次 Vivado %s / `%s` 的结果单独列在“本批复验”一行，不混用）"
            % (V["f6_tool"], V["f6_part"], V["vivado_ver"], V["fpga_part"])
        )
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
    global DRAFT
    DRAFT = "--draft" in sys.argv[1:]
    V = collect()
    tpl = read_text(os.path.join(REPORT_DIR, "report_template.md"))
    out = render(tpl, V)
    stem = "report_draft" if DRAFT else "report"
    md_path = os.path.join(REPORT_DIR, stem + ".md")
    with open(md_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)
    docx_path = md2docx.convert(md_path, os.path.join(REPORT_DIR, stem + ".docx"))
    with open(os.path.join(RES_DIR, "report_values_draft.json" if DRAFT else "report_values.json"), "w",
              encoding="utf-8") as f:
        json.dump(V, f, indent=1, ensure_ascii=False)
    print("[report] %s (%d chars) and %s written; %d values filled%s" % (
        md_path, len(out), docx_path, len(V), " [DRAFT, not a deliverable]" if DRAFT else ""))


if __name__ == "__main__":
    main()
