#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_regression.py —— 一条命令跑完整仿真回归（Vivado xsim，覆盖基线 + v2 升级路线）并汇总结果。

  python scripts/run_regression.py            # 完整回归
  python scripts/run_regression.py --quick    # 冒烟（快速核对全部单元与顶层组）

阶段：
  0) 系数 ROM 与 golden_model / golden_v2 一致性检查（gen_pla_rom.py + gen_v2_roms.py）
  1) 单元测试：exp 单元（PLA/i-exp/Direct 95-LUT 全域穷举含 Mask）、倒数单元（原 LOD + v2 64×16b 无减法种子表）+ 共享乘法器
  2) 顶层回归：
     - 原基线全量：n8/n64/n128/n256 + misc（含对抗边界用例与 N=49）+ var_pla_h* / var_iexp + online (base-2)
     - v2 升级路线：v2_direct (Direct 95-LUT + 2-step Seed-NR)、v2_online_nat (自然底单遍 + 2-step Seed-NR)、
                    v2_full (四模式动态切换 + 2-step Seed-NR)
  3) 汇总：轨 1 bit-exact（TB 内比对 + Python 独立复核）、轨 2 定点 vs FP64 误差、覆盖率、cycles/vector。
输出：results/regression_summary.md, regression.json, track2_errors.csv, cycles.csv, regression_hashes.txt
"""
import argparse
import csv
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

import numpy as np

from common import (LOG_DIR, MODEL_DIR, RES_DIR, ROOT, RTL_DIR, RTL_FILES, SIM_DIR, TB_DIR, VIVADO_VER, md_table,
                    read_text, xsim_build, xsim_run)
import gen_vectors as gv
import golden_model as gm
import softmax_ref as ref


def rtl_sources():
    return [os.path.join(RTL_DIR, f) for f in RTL_FILES]


def log(msg):
    print("[regress %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


# ----------------------------------------------------------------------------- stage 0/1
def stage_rom():
    ok_all = True
    for script in ("gen_pla_rom.py", "gen_v2_roms.py"):
        p = subprocess.run([sys.executable, os.path.join(MODEL_DIR, script), "--check"],
                           capture_output=True, text=True)
        ok = (p.returncode == 0)
        log("ROM check (%s): %s %s" % (script, "PASS" if ok else "FAIL", p.stdout.strip()))
        ok_all &= ok
    return ok_all


def parse_result(text):
    m = re.findall(r"^RESULT: (\w+)", text, re.M)
    return bool(m) and m[-1] == "PASS"


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def drop_stale(path):
    if os.path.exists(path):
        os.remove(path)


def stage_unit():
    wd = os.path.join(SIM_DIR, "unit")
    os.makedirs(wd, exist_ok=True)
    res = {}
    n_exp = gv.gen_exp_unit(os.path.join(wd, "exp_unit.stim"))
    n_rec = gv.gen_recip_unit(os.path.join(wd, "recip.stim"), use_seed_lut=False)
    n_rec_seed = gv.gen_recip_unit(os.path.join(wd, "recip_seed.stim"), use_seed_lut=True)
    tests = [
        ("exp_unit", "tb_exp_unit", "exp_unit.stim", n_exp, []),
        ("recip", "tb_recip", "recip.stim", n_rec, ["USE_SEED_LUT=0"]),
        ("recip_seed", "tb_recip", "recip_seed.stim", n_rec_seed, ["USE_SEED_LUT=1"]),
    ]
    all_ok = True
    for name, top, stim, nrec, gens in tests:
        ok = xsim_build(wd, top, rtl_sources() + [os.path.join(TB_DIR, top + ".v")], "snap_" + name,
                        generics=gens, log_prefix=name)
        summary = ""
        if ok:
            drop_stale(os.path.join(wd, name + "_sim.log"))
            rc, sec, lp = xsim_run(wd, "snap_" + name, ["STIM=" + stim], name + "_sim.log")
            txt = read_text(lp) if os.path.exists(lp) else ""
            ok = (rc == 0) and parse_result(txt)
            m = re.findall(r"^SUMMARY (.*)$", txt, re.M)
            summary = m[-1] if m else ""
            info = re.findall(r"^INFO (.*)$", txt, re.M)
            if info:
                summary += "；" + info[-1]
        else:
            summary = "BUILD FAILED (see sim/unit/%s_xvlog.log / _xelab.log)" % name
        res[name] = dict(ok=ok, records=nrec, summary=summary)
        all_ok &= ok
        log("unit %-11s : %s  %s" % (name, "PASS" if ok else "FAIL", summary))
    return all_ok, res


# ----------------------------------------------------------------------------- stage 2
def make_groups(a):
    groups = []
    for n in gv.N_LIST:
        groups.append(dict(name="n%d" % n, generics=[], is_v2_nat=False, record_cyc=True,
                           gen=lambda p, fid, n=n: gv.gen_main_group(p, n, a.trials_default, a.trials_other, fid)))
    groups.append(dict(name="misc", generics=[], is_v2_nat=False, record_cyc=True,
                       gen=lambda p, fid: gv.gen_misc_group(p, a.trials_mixed, fid)))
    for fm, fh in ((0, 0), (0, 1), (0, 2), (0, 3), (1, -1)):
        nm = "var_pla_h%d" % fh if fm == 0 else "var_iexp"
        gens = ["FIX_MODE=%d" % fm] + (["FIX_H=%d" % fh] if fm == 0 else [])
        groups.append(dict(name=nm, generics=gens, is_v2_nat=False, record_cyc=False,
                           gen=lambda p, fid, fm=fm, fh=fh: gv.gen_variant_group(p, fm, max(fh, 0), a.trials_variant, fid)))
    groups.append(dict(name="online", generics=["EN_ONLINE=1"], is_v2_nat=False, record_cyc=True,
                       gen=lambda p, fid: gv.gen_online_group(p, a.trials_online, fid)))
    # v2 upgraded architecture groups
    groups.append(dict(name="v2_direct", generics=["FIX_MODE=2", "USE_SEED_LUT=1"], is_v2_nat=False, record_cyc=True,
                       gen=lambda p, fid: gv.gen_v2_direct_group(p, a.trials_v2, fid)))
    groups.append(dict(name="v2_online_nat", generics=["FIX_MODE=3", "EN_ONLINE=2", "USE_SEED_LUT=1"],
                       is_v2_nat=True, record_cyc=True,
                       gen=lambda p, fid: gv.gen_v2_online_nat_group(p, a.trials_v2, fid)))
    groups.append(dict(name="v2_full", generics=["EN_DIRECT_LUT=1", "EN_ONLINE=2", "USE_SEED_LUT=1"],
                       is_v2_nat=True, record_cyc=False,
                       gen=lambda p, fid: gv.gen_v2_full_group(p, a.trials_v2, fid)))
    groups.append(dict(name="v2_mask", generics=["EN_DIRECT_LUT=1", "EN_ONLINE=2", "USE_SEED_LUT=1", "EN_MASK=1"],
                       is_v2_nat=True, is_mask=True, record_cyc=False,
                       gen=lambda p, fid: gv.gen_v2_mask_group(p, a.trials_v2, fid)))
    if a.groups:
        want = set(a.groups.split(","))
        groups = [g for g in groups if g["name"] in want]
    return groups


def run_group(g):
    wd = os.path.join(SIM_DIR, "top_" + g["name"])
    os.makedirs(wd, exist_ok=True)
    t0 = time.time()
    ok = xsim_build(wd, "tb_softmax_top", rtl_sources() + [os.path.join(TB_DIR, "tb_softmax_top.v")],
                    "snap_top", generics=g["generics"])
    g["build_ok"] = ok
    g["workdir"] = wd
    if not ok:
        g["sim_ok"] = False
        g["log"] = os.path.join(wd, "build_xelab.log")
        return g
    drop_stale(os.path.join(wd, "sim.log"))
    drop_stale(os.path.join(wd, "rtl_out.txt"))
    rc, sec, lp = xsim_run(wd, "snap_top", ["STIM=stim.txt", "OUT=rtl_out.txt"], "sim.log")
    g["xsim_rc"] = rc
    g["log"] = lp
    g["sim_seconds"] = sec
    g["total_seconds"] = time.time() - t0
    return g


def parse_sim_log(g):
    txt = read_text(g["log"])
    g["sim_ok"] = (g.get("xsim_rc", 1) == 0) and parse_result(txt)
    m = re.findall(r"^SUMMARY (.*)$", txt, re.M)
    g["tb_summary"] = dict(kv.split("=") for kv in m[-1].split()) if m else {}
    g["cyc"] = []
    for line in re.findall(r"^CYC (.*)$", txt, re.M):
        d = {k: int(v) for k, v in (kv.split("=") for kv in line.split())}
        # Map hardware mode=3 on EN_ONLINE=2 builds to logical mode=4 (online_nat)
        if d["mode"] == 3 and g.get("is_v2_nat"):
            d["mode"] = ref.MODE_ONLINE_NAT
        g["cyc"].append(d)
    g["cover"] = {}
    for line in re.findall(r"^COVER (.*)$", txt, re.M):
        toks = line.split()
        if toks[0] == "pla":
            kv = dict(t.split("=") for t in toks[1:])
            g["cover"]["pla_h%s" % kv["h"]] = (int(kv["seg_hit"]), int(kv["seg_total"]))
        elif toks[0] == "iexp":
            kv = dict(t.split("=") for t in toks[1:])
            g["cover"]["iexp_z"] = (int(kv["z_hit"]), int(kv["z_total"]))
        elif toks[0] == "dlut":
            kv = dict(t.split("=") for t in toks[1:])
            g["cover"]["dlut_d"] = (int(kv["d_hit"]), int(kv["d_total"]))
        elif toks[0] == "online":
            prefix = "online_nat_" if g.get("is_v2_nat") else "online_"
            for t in toks[1:]:
                k, v = t.split("=")
                g["cover"][prefix + k] = int(v)
        else:
            for t in toks:
                k, v = t.split("=")
                g["cover"][k] = int(v)
    g["n_error_lines"] = len(re.findall(r"^(ERROR|MISMATCH)", txt, re.M))


# ----------------------------------------------------------------------------- stage 3
def dist_of(kind):
    if kind in ("uniform", "attn"):
        return kind
    if kind.startswith("mixed_"):
        return kind[6:]
    if kind.startswith("adv_"):
        return "adversarial"
    if kind in ("all_equal", "one_dominant", "all_min", "alternating", "ramp", "sparse_peak"):
        return "boundary"
    return "misc"


def analyze_group(g, errs_by_key, rows_by_key, mask_rows_by_key, kind_stats):
    wd = g["workdir"]
    recs = gv.parse_stim(os.path.join(wd, "stim.txt"))
    meta = {}
    with open(os.path.join(wd, "stim.meta.csv"), "r", encoding="ascii") as f:
        for row in csv.DictReader(f):
            meta[int(row["id"])] = row
    rtl = {}
    out_path = os.path.join(wd, "rtl_out.txt")
    if os.path.exists(out_path):
        with open(out_path, "r", encoding="ascii", errors="replace") as f:
            for line in f:
                t = line.split()
                if t:
                    try:
                        rtl[int(t[0])] = np.array([int(v, 16) for v in t[1:]], dtype=np.int64)
                    except ValueError:
                        rtl[int(t[0])] = None
    n_bad = n_missing = 0
    for rc in recs:
        got = rtl.get(rc["id"])
        if got is None or len(got) != rc["len"]:
            n_missing += 1
            continue
        m = meta[rc["id"]]
        kind = m["kind"]
        logical_mode = int(m["mode"])
        exact = bool(np.array_equal(got, rc["exp"]))
        if not exact:
            n_bad += 1
        ks_key = kind if not kind.startswith("len") else "odd_len_" + kind.split("_", 1)[1]
        ks = kind_stats.setdefault(ks_key, [0, 0])
        ks[0] += 1
        ks[1] += int(exact)
        q = got.astype(np.float64) / 256.0
        if rc.get("mask") is not None:
            mask_arr = rc["mask"].astype(bool)
            if not np.any(mask_arr):
                continue  # all-masked row: all-zero output verified in Track 1; excluded from normalization error
            p = ref.fp_reference_masked(rc["x"], mask_arr, logical_mode)
            err = np.abs(q - p)
            mkey = (logical_mode, rc["hcode"] if logical_mode == 0 else -1, rc["iters"], rc["len"])
            valid_idx = np.flatnonzero(mask_arr)
            p_v, q_v = p[valid_idx], q[valid_idx]
            mask_rows_by_key.setdefault(mkey, []).append((
                float(err.max()), int(np.argmax(q_v) == np.argmax(p_v)), int(q_v[int(np.argmax(p_v))] == q_v.max())))
            continue
        p = ref.fp_reference(rc["x"], logical_mode)
        err = np.abs(q - p)
        key = (logical_mode, rc["hcode"] if logical_mode == 0 else -1, rc["iters"], rc["len"], dist_of(kind))
        errs_by_key.setdefault(key, []).append(err.astype(np.float32))
        rows_by_key.setdefault(key, []).append((
            float(err.max()), float(np.quantile(err, 0.99)), float(err.mean()), float(abs(q.sum() - 1.0)),
            int(np.argmax(q) == np.argmax(p)), int(q[int(np.argmax(p))] == q.max())))
    g["py_vectors"] = len(recs)
    g["py_bad"] = n_bad
    g["py_missing"] = n_missing
    g["py_ok"] = (n_bad == 0 and n_missing == 0 and len(recs) > 0)


def row_label(r):
    name = {
        "pla": "PLA h=%s" % r["h"],
        "iexp": "i-exp",
        "dlut": "v2 Direct 95-LUT (Seed-NR)",
        "online2": "online base-2（参照为 base-2 softmax）",
        "online_nat": "v2 online 自然底 (e^(q/8)=2^k·M, Seed-NR)",
    }[r["mode"]]
    return "%s, iters=%d" % (name, r["iters"])


ROUTE_CN = {
    0: "PLA (LOD)",
    1: "i-exp (LOD)",
    2: "v2 Direct 95-LUT (Seed)",
    3: "online base-2 (LOD)",
    4: "v2 online 自然底 (Seed)",
}


def main():
    ap = argparse.ArgumentParser(description="softmax accelerator regression (xsim)")
    ap.add_argument("--quick", action="store_true", help="smoke run with few random vectors")
    ap.add_argument("--trials-default", type=int, default=2000)
    ap.add_argument("--trials-other", type=int, default=1000)
    ap.add_argument("--trials-mixed", type=int, default=1500)
    ap.add_argument("--trials-variant", type=int, default=200)
    ap.add_argument("--trials-online", type=int, default=1000)
    ap.add_argument("--trials-v2", type=int, default=400)
    ap.add_argument("--jobs", type=int, default=5)
    ap.add_argument("--groups", default="", help="comma separated subset, e.g. v2_direct,v2_online_nat")
    ap.add_argument("--skip-unit", action="store_true")
    a = ap.parse_args()
    if a.quick:
        a.trials_default, a.trials_other, a.trials_mixed, a.trials_variant, a.trials_online, a.trials_v2 = (
            40, 10, 60, 8, 16, 20)

    t_start = time.time()
    os.makedirs(RES_DIR, exist_ok=True)
    os.makedirs(LOG_DIR, exist_ok=True)
    ok_all = True

    ok_rom = stage_rom()
    ok_all &= ok_rom
    unit_res = {}
    if not a.skip_unit:
        ok_unit, unit_res = stage_unit()
        ok_all &= ok_unit

    groups = make_groups(a)
    fid = 0
    for g in groups:
        wd = os.path.join(SIM_DIR, "top_" + g["name"])
        os.makedirs(wd, exist_ok=True)
        t0 = time.time()
        g["vectors"] = g["gen"](os.path.join(wd, "stim.txt"), fid)
        fid += g["vectors"]
        log("generated %-14s : %6d vectors (%.1fs)" % (g["name"], g["vectors"], time.time() - t0))
    log("running %d xsim jobs (%d in parallel) ..." % (len(groups), a.jobs))
    with ThreadPoolExecutor(max_workers=a.jobs) as ex:
        list(ex.map(run_group, groups))

    errs_by_key, rows_by_key, mask_rows_by_key, kind_stats = {}, {}, {}, {}
    for g in groups:
        if g["build_ok"]:
            parse_sim_log(g)
            analyze_group(g, errs_by_key, rows_by_key, mask_rows_by_key, kind_stats)
        else:
            g.update(sim_ok=False, py_ok=False, tb_summary={}, cyc=[], cover={}, py_vectors=0, py_bad=0, py_missing=0)
        ok = g["sim_ok"] and g["py_ok"]
        ok_all &= ok
        log("group %-14s : %s  TB[%s]  py_check bad=%d missing=%d  sim %.0fs" % (
            g["name"], "PASS" if ok else "FAIL",
            " ".join("%s=%s" % kv for kv in g["tb_summary"].items()), g["py_bad"], g["py_missing"],
            g.get("sim_seconds", 0)))

    # ------------------------------------------------------------- track 2 table
    t2_rows = []
    for key in sorted(errs_by_key):
        mode, hcode, iters, n, dist = key
        e = np.concatenate(errs_by_key[key])
        r = np.array(rows_by_key[key], dtype=np.float64)
        t2_rows.append(dict(
            mode=ref.MODE_NAME[mode], h=(ref.H_OF_CODE[hcode] if mode == 0 else ""), iters=iters, n=n, dist=dist,
            vectors=len(r), max_abs=float(r[:, 0].max()), p99_abs_global=float(np.quantile(e, 0.99)),
            p99_abs_vecmean=float(r[:, 1].mean()), mean_abs=float(e.mean()), sum_dev_mean=float(r[:, 3].mean()),
            sum_dev_max=float(r[:, 3].max()), top1_rate=float(r[:, 4].mean()), top1_tie_aware=float(r[:, 5].mean())))
    with open(os.path.join(RES_DIR, "track2_errors.csv"), "w", encoding="utf-8", newline="") as f:
        if t2_rows:
            wr = csv.DictWriter(f, fieldnames=list(t2_rows[0].keys()))
            wr.writeheader()
            wr.writerows(t2_rows)

    # ------------------------------------------------------------- cycles table
    cyc_rows = {}
    for g in groups:
        if not g.get("record_cyc", True):
            continue
        for c in g["cyc"]:
            k = (c["mode"], c["iters"], c["len"])
            o = cyc_rows.setdefault(k, dict(mode=c["mode"], iters=c["iters"], len=c["len"], cyc_min=c["cyc_min"],
                                            cyc_max=c["cyc_max"], per_min=c["per_min"], per_max=c["per_max"], cnt=0,
                                            **{s: c.get(s, 0) for s in ("s_load", "s_max", "s_exp", "s_sum", "s_recip", "s_out")}))
            o["cyc_min"] = min(o["cyc_min"], c["cyc_min"])
            o["cyc_max"] = max(o["cyc_max"], c["cyc_max"])
            if c["per_min"]:
                o["per_min"] = min(o["per_min"], c["per_min"]) if o["per_min"] else c["per_min"]
            o["per_max"] = max(o["per_max"], c["per_max"])
            o["cnt"] += c["cnt"]
    cyc_list = [cyc_rows[k] for k in sorted(cyc_rows)]
    with open(os.path.join(RES_DIR, "cycles.csv"), "w", encoding="utf-8", newline="") as f:
        if cyc_list:
            wr = csv.DictWriter(f, fieldnames=list(cyc_list[0].keys()))
            wr.writeheader()
            wr.writerows(cyc_list)

    # ------------------------------------------------------------- coverage
    cover = {}
    for g in groups:
        for k, v in g["cover"].items():
            if isinstance(v, tuple):
                if g["name"].startswith("var_"):
                    continue
                cur = cover.get(k, (0, v[1]))
                cover[k] = (max(cur[0], v[0]), v[1])
            elif k.endswith("renorm_max_shift"):
                cover[k] = max(cover.get(k, 0), v)
            else:
                cover[k] = cover.get(k, 0) + v

    # ------------------------------------------------------------- summary markdown
    tot_vec = sum(g["vectors"] for g in groups)
    tot_elem = sum(int(g["tb_summary"].get("elems", 0)) for g in groups)
    md = []
    md.append("# 仿真回归汇总（自动生成：scripts/run_regression.py）\n")
    md.append("- 时间：%s；仿真器：Vivado xsim %s；随机种子基值 %d（固定）" %
              (time.strftime("%Y-%m-%d %H:%M:%S"), VIVADO_VER, gv.BASE_SEED))
    md.append("- 规模：%d 条向量，%d 个输出元素；模式 %s" % (tot_vec, tot_elem, "quick" if a.quick else "full"))
    md.append("- 总结论：**%s**\n" % ("PASS（全部 bit-exact）" if ok_all else "FAIL"))
    md.append("## 1. 单元测试\n")
    md.append(md_table(["测试", "记录数", "结果", "TB 汇总"],
                       [[k, v["records"], "PASS" if v["ok"] else "FAIL", v["summary"]] for k, v in unit_res.items()]))
    md.append("## 2. 顶层回归（轨 1：RTL vs 定点参考模型逐位一致）\n")
    rows = []
    for g in groups:
        s = g["tb_summary"]
        rows.append([g["name"], " ".join(g["generics"]) or "全可配置(基线)", g["vectors"], s.get("elems", "-"),
                     s.get("bad_vectors", "-"), s.get("bad_elems", "-"), s.get("acc_errs", "-"), s.get("r_errs", "-"),
                     s.get("nr_fails", "-"), s.get("flag_errs", "-"), s.get("proto_errs", "-"),
                     "%d/%d" % (g["py_bad"], g["py_missing"]),
                     "PASS" if (g["sim_ok"] and g["py_ok"]) else "FAIL"])
    md.append(md_table(["组", "DUT 参数", "向量", "元素", "错向量", "错元素", "acc 错", "r 错", "NR 断言失败",
                        "标志错", "AXIS 协议错", "Python 复核 错/缺", "结果"], rows))
    md.append("按用例类别统计（Python 侧对 RTL 输出转储独立复核）：\n")
    md.append(md_table(["用例类别", "向量数", "bit-exact 数"],
                       [[k, v[0], v[1]] for k, v in sorted(kind_stats.items()) if not k.startswith("odd_len_")] +
                       [["odd_len_*（N=1..255 任意长度含 N=49/236）",
                         sum(v[0] for k, v in kind_stats.items() if k.startswith("odd_len_")),
                         sum(v[1] for k, v in kind_stats.items() if k.startswith("odd_len_"))]]))
    md.append("## 3. 覆盖率（TB 内部探针，各组取并集/求和）\n")
    crow = []
    for k, nm in (("pla_h0", "PLA h=1 段命中"), ("pla_h1", "PLA h=0.5 段命中"), ("pla_h2", "PLA h=0.25 段命中"),
                  ("pla_h3", "PLA h=0.125 段命中"), ("iexp_z", "i-exp 移位量 z 命中"),
                  ("dlut_d", "v2 Direct 95-LUT 差值 d∈[0,94] 命中")):
        if k in cover:
            crow.append([nm, "%d / %d" % cover[k]])
    for k, nm in (("clamp_events", "clamp 事件数（域外置 0，EXP 遍）"), ("sat_events", "golden 预期饱和事件数"),
                  ("sat_cnt_port", "DUT sat_cnt 端口计数（各仿真进程末值之和）"),
                  ("prot_events", "除零保护触发次数（非掩码顶层，safe softmax 下应为 0）"),
                  ("prot_events_mask", "全屏蔽行除零保护触发次数（EN_MASK=1 设计语义）"),
                  ("mask_events", "Attention Mask 屏蔽元素总数（s_axis_tuser=0）"),
                  ("allmask_frames", "Attention Mask 全屏蔽行帧数（输出全 0）"),
                  ("nr_checks", "NR 收敛断言检查次数"),
                  ("online_renorm_events", "基线 online(base-2) renorm 事件数"),
                  ("online_renorm_max_shift", "基线 online(base-2) 最大右移量"),
                  ("online_nat_renorm_events", "v2 online(自然底) renorm 事件数"),
                  ("online_nat_renorm_max_shift", "v2 online(自然底) 6-bit 最大右移量（上限 46）")):
        if k in cover:
            crow.append([nm, cover[k]])
    md.append(md_table(["覆盖项", "结果"], crow))
    md.append("## 4. cycles/vector（TB 实测，无反压、输入连续有效；period = 相邻帧起点间隔）\n")
    cyc_show = [c for c in cyc_list
                if (c["len"] in gv.V2_N_LIST) and (
                    (c["mode"] in (0, 1, 3) and c["iters"] in (2, 3, 4)) or
                    (c["mode"] in (2, 4) and c["iters"] in (1, 2, 3)))]
    md.append(md_table(["路线", "iters", "N", "cycles/vector", "帧周期(背靠背)", "s_recip", "样本数"],
                       [[ROUTE_CN.get(c["mode"], c["mode"]), c["iters"], c["len"],
                         c["cyc_min"] if c["cyc_min"] == c["cyc_max"] else "%d..%d" % (c["cyc_min"], c["cyc_max"]),
                         c["per_min"] if c["per_min"] == c["per_max"] else "%d..%d" % (c["per_min"], c["per_max"]),
                         c["s_recip"], c["cnt"]] for c in cyc_show]))
    md.append("## 5. 轨 2：定点 vs 高精度浮点（float64）误差（由 RTL 实际输出计算；N 与分布分列）\n")
    md.append("max_abs 单位为概率（1/256 = 0.003906）；P99 为全部元素的 99 分位；同时列出严格 top-1 与并列感知 top-1。\n")
    t2_show = [r for r in t2_rows if (
        (r["mode"] in ("pla", "iexp", "online2") and r["iters"] == 4 and r["n"] in gv.N_LIST) or
        (r["mode"] in ("dlut", "online_nat") and r["iters"] in (1, 2) and r["n"] in gv.V2_N_LIST)
    ) and r["dist"] in ("uniform", "attn", "boundary", "adversarial")]
    md.append(md_table(["配置", "N", "分布", "向量", "MAX abs", "P99 abs", "mean abs", "sum_dev 均值", "top-1", "top-1(并列感知)"],
                       [[row_label(r),
                         r["n"], r["dist"], r["vectors"], "%.5f" % r["max_abs"], "%.5f" % r["p99_abs_global"],
                         "%.5f" % r["mean_abs"], "%.4f" % r["sum_dev_mean"], "%.2f%%" % (100 * r["top1_rate"]),
                         "%.2f%%" % (100 * r["top1_tie_aware"])] for r in t2_show]))
    md.append("（完整配置与其余长度明细见 results/track2_errors.csv）\n")
    if mask_rows_by_key:
        md.append("## 6. Attention Mask（EN_MASK=1）轨 2 精度汇总（覆盖全部 4 路线与 iters=1/2）\n")
        md.append("参照为“有效元素做自然底 FP64 Softmax、屏蔽元素强制 0”；全屏蔽行输出全 0 已在轨 1 逐位通过，不计入归一化误差。\n")
        m_tab = []
        for mk in sorted(mask_rows_by_key):
            mode_i, hc_i, it_i, n_i = mk
            if n_i not in gv.V2_N_LIST:
                continue
            arr = np.array(mask_rows_by_key[mk], dtype=np.float64)
            mx = float(arr[:, 0].max())
            m_tab.append([
                row_label(dict(mode=ref.MODE_NAME[mode_i], h=(ref.H_OF_CODE[hc_i] if mode_i == 0 else ""), iters=it_i)),
                n_i, len(arr), "%.5f" % mx, "%.2f" % (mx * 256.0), "%.2f%%" % (100.0 * float(arr[:, 2].mean()))
            ])
        md.append(md_table(["配置", "N", "非全屏蔽向量数", "MAX abs", "折合 LSB", "并列感知 top-1"], m_tab))
    with open(os.path.join(RES_DIR, "regression_summary.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md))

    js = dict(ok=bool(ok_all), quick=bool(a.quick), time=time.strftime("%Y-%m-%d %H:%M:%S"),
              vivado_ver=VIVADO_VER, vectors=tot_vec, elems=tot_elem, rom_ok=ok_rom, unit=unit_res,
              cover={k: (list(v) if isinstance(v, tuple) else v) for k, v in cover.items()},
              groups=[dict(name=g["name"], generics=g["generics"], vectors=g["vectors"], tb=g["tb_summary"],
                           sim_ok=g["sim_ok"], py_ok=g["py_ok"], py_bad=g["py_bad"], py_missing=g["py_missing"],
                           sim_seconds=g.get("sim_seconds", 0)) for g in groups],
              cycles=cyc_list, kind_stats=kind_stats, wall_seconds=time.time() - t_start)
    with open(os.path.join(RES_DIR, "regression.json"), "w", encoding="utf-8") as f:
        json.dump(js, f, indent=1, ensure_ascii=False)

    hash_lines = ["# SHA-256 of this regression's raw outputs. Generated by scripts/run_regression.py.",
                  "# sim.log includes a timestamp, so its hash changes on every rerun; stim/rtl_out should not."]
    for g in groups:
        wd = g.get("workdir")
        if not wd:
            continue
        for rel in ("stim.txt", "rtl_out.txt", "sim.log"):
            path = os.path.join(wd, rel)
            if os.path.exists(path):
                hash_lines.append("%s  sim/top_%s/%s" % (sha256_file(path), g["name"], rel))
    with open(os.path.join(RES_DIR, "regression_hashes.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(hash_lines) + "\n")
    log("hashes -> results/regression_hashes.txt")
    log("summary -> results/regression_summary.md  (%.0fs total)" % (time.time() - t_start))
    log("REGRESSION %s : %d vectors, %d elements" % ("PASS" if ok_all else "FAIL", tot_vec, tot_elem))
    sys.exit(0 if ok_all else 1)


if __name__ == "__main__":
    main()
