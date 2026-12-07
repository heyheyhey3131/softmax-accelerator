#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_sweep.py —— 设计空间实验：h / iters 扫描表（含 v2 直查 LUT 与自然底 Online 对照）+ Pareto 图。

  python scripts/run_sweep.py             # golden 扫描 + RTL 关键点复核(xsim) + 出图
  python scripts/run_sweep.py --no-rtl    # 只做 golden 扫描与出图
"""
import argparse
import csv
import os
import re
import sys
import time

import numpy as np

from common import (FIG_DIR, FPGA_PART, RES_DIR, RTL_DIR, RTL_FILES, SIM_DIR, TB_DIR, md_table, read_csv, read_text,
                    setup_mpl, xsim_build, xsim_run)
import gen_vectors as gv
import golden_model as gm
import golden_v2 as g2
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
DISTS = ["uniform", "attn"]
ROUTES = [(0, 0), (0, 1), (0, 2), (0, 3), (1, 1)]
ITERS = [1, 2, 3, 4, 5]
LSB = 1.0 / 256.0
ROM_BITS = {(0, 0): 512, (0, 1): 1024, (0, 2): 2048, (0, 3): 4096, (1, 1): 0,
            (2, 3): 95 * 17, (4, 3): 256 * 26}
SYN_VARIANT = {(0, 0): "pla_h1", (0, 1): "pla_h0p5", (0, 2): "pla_h0p25", (0, 3): "pla_h0p125",
               (1, 1): "iexp", (2, 3): "v2_direct_seed2", (4, 3): "v2_online_nat"}
KEYPOINTS = [(0, 1, 4), (0, 2, 4), (0, 0, 4), (0, 3, 4), (1, 1, 4), (0, 1, 3), (0, 2, 3), (0, 1, 2), (1, 1, 3)]


def route_name(mode, hcode):
    if mode == 0:
        return "PLA h=%g" % ref.H_OF_CODE[hcode]
    if mode == 1:
        return "i-exp"
    if mode == 2:
        return "v2 Direct 95-LUT"
    return "v2 Online 自然底"


def log(msg):
    print("[sweep %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def recip_vec(acc, iters):
    k = np.maximum(0, np.ceil(np.log2(acc)).astype(np.int64) - gm.F_E)
    r = (1 << gm.F_R) >> k
    two = 2 << gm.F_R
    for _ in range(iters):
        sr = (acc * r) >> gm.F_E
        r = (r * (two - sr)) >> gm.F_R
    return r


def make_vectors(n, dist, trials):
    rng = np.random.default_rng([SEED, n, DISTS.index(dist)])
    q = [ref.random_vector(rng, n, dist) for _ in range(trials)]
    q += [v for _, v in ref.boundary_vectors(n)]
    return np.stack(q).astype(np.int64)


def fixed_batch(q, mode, hcode, iters, use_seed_lut=False):
    if mode == 2:
        d = q.max(axis=1, keepdims=True) - q
        e_q = g2.exp_direct_lut_int(d)
        acc = e_q.sum(axis=1)
        r = g2.recip_seed_vec(acc, iters) if use_seed_lut else recip_vec(acc, iters)
        return np.clip((e_q * r[:, None] + (1 << 31)) >> 32, 0, 255)
    if mode == 4:
        return np.stack([g2.online_nat_trace(v, iters=iters, use_seed_lut=use_seed_lut)["out"] for v in q])
    q_x = q * 32
    q_x = q_x - q_x.max(axis=1, keepdims=True)
    e_q = ref.exp_int(q_x, mode, hcode)
    acc = e_q.sum(axis=1)
    r = g2.recip_seed_vec(acc, iters) if use_seed_lut else recip_vec(acc, iters)
    return np.clip((e_q * r[:, None] + (1 << 31)) >> 32, 0, 255)


def fp_ref(q):
    x = q.astype(np.float64) / gm.S_IN
    e = np.exp(x - x.max(axis=1, keepdims=True))
    return e / e.sum(axis=1, keepdims=True)


def metrics(out, p, trials):
    err = np.abs(out / 256.0 - p)
    am = p.argmax(axis=1)
    rows = np.arange(len(out))
    return dict(max_abs=float(err.max()), max_abs_rand=float(err[:trials].max()),
                p99=float(np.quantile(err, 0.99)), mean=float(err.mean()),
                sum_dev=float(np.abs(out.sum(axis=1) / 256.0 - 1.0).mean()),
                top1=float(np.mean(out.argmax(axis=1) == am)),
                top1_tie=float(np.mean(out[rows, am] == out.max(axis=1))))


def sweep_golden(trials):
    rows = []
    hist = None
    for n in N_LIST:
        for dist in DISTS:
            q = make_vectors(n, dist, trials)
            p = fp_ref(q)
            for mode, hcode in ROUTES:
                for it in ITERS:
                    out = fixed_batch(q, mode, hcode, it, use_seed_lut=False)
                    for i in range(0, len(q), max(1, len(q) // 12)):
                        g = gm.softmax_fixed(q[i], ref.MODE_NAME[mode], ref.H_OF_CODE[hcode], it,
                                             ref.coeffs(hcode) if mode == 0 else None)
                        assert np.array_equal(g, out[i]), "vectorised sweep != golden_model.softmax_fixed"
                    m = metrics(out, p, trials)
                    m.update(mode=mode, hcode=hcode, route=route_name(mode, hcode), iters=it, n=n, dist=dist,
                             vectors=len(q))
                    rows.append(m)
                    if n == 128 and dist == "attn" and it == 4:
                        hist = hist or {}
                        hist[(mode, hcode)] = ((out / 256.0 - p) / LSB).ravel()
            # v2 Direct 95-LUT + Seed-LUT NR (iters=1..4)
            for it in (1, 2, 3, 4):
                out = fixed_batch(q, 2, 3, it, use_seed_lut=True)
                m = metrics(out, p, trials)
                m.update(mode=2, hcode=3, route=route_name(2, 3), iters=it, n=n, dist=dist, vectors=len(q))
                rows.append(m)
                if n == 128 and dist == "attn" and it == 2:
                    hist[(2, 3)] = ((out / 256.0 - p) / LSB).ravel()
            # v2 Natural-Base Online + Seed-LUT NR (iters=2; subsample fast check if trials large)
            out_nat = fixed_batch(q, 4, 3, 2, use_seed_lut=True)
            m = metrics(out_nat, p, trials)
            m.update(mode=4, hcode=3, route=route_name(4, 3), iters=2, n=n, dist=dist, vectors=len(q))
            rows.append(m)
        log("golden sweep N=%d done" % n)
    return rows, hist


def rtl_keypoints(n_trials):
    wd = os.path.join(SIM_DIR, "sweep_rtl")
    os.makedirs(wd, exist_ok=True)
    w = gv.StimWriter(os.path.join(wd, "stim.txt"), 0)
    plan = []
    for n in (8, 128):
        for dist in DISTS:
            q = make_vectors(n, dist, n_trials)
            for cfg in KEYPOINTS:
                first = w.next_id
                for v in q:
                    w.add("sweep", v, *cfg)
                plan.append((n, dist, cfg, first, len(q), q))
    w.close()
    srcs = [os.path.join(RTL_DIR, f) for f in RTL_FILES] + [os.path.join(TB_DIR, "tb_softmax_top.v")]
    if not xsim_build(wd, "tb_softmax_top", srcs, "snap_top"):
        log("RTL keypoint build FAILED")
        return None
    for stale in ("sim.log", "rtl_out.txt"):
        if os.path.exists(os.path.join(wd, stale)):
            os.remove(os.path.join(wd, stale))
    rc, sec, lp = xsim_run(wd, "snap_top", ["STIM=stim.txt", "OUT=rtl_out.txt"], "sim.log")
    txt = read_text(lp) if os.path.exists(lp) else ""
    m = re.search(r"^SUMMARY vectors=(\d+) ", txt, re.M)
    tb_pass = (rc == 0) and bool(re.search(r"^RESULT: PASS", txt, re.M)) \
        and not re.search(r"^(ERROR|MISMATCH)", txt, re.M) and bool(m) and int(m.group(1)) == w.count
    if not tb_pass:
        log("RTL keypoint simulation FAILED (rc=%d, TB vectors=%s, expected %d)" % (rc, m.group(1) if m else "?", w.count))
        return None
    rtl = {}
    with open(os.path.join(wd, "rtl_out.txt"), "r", encoding="ascii", errors="replace") as f:
        for line in f:
            t = line.split()
            if t:
                rtl[int(t[0])] = [int(v, 16) for v in t[1:]]
    if len(rtl) != w.count:
        log("RTL keypoint dump incomplete: %d of %d frames" % (len(rtl), w.count))
        return None
    res = []
    for n, dist, cfg, first, cnt, q in plan:
        out_rtl = np.array([rtl[first + i] for i in range(cnt)], dtype=np.int64)
        out_gold = fixed_batch(q, cfg[0], cfg[1], cfg[2])
        p = fp_ref(q)
        mr, mg = metrics(out_rtl, p, n_trials), metrics(out_gold, p, n_trials)
        res.append(dict(n=n, dist=dist, route=route_name(cfg[0], cfg[1]), iters=cfg[2], vectors=cnt,
                        bit_exact=bool(np.array_equal(out_rtl, out_gold)),
                        rtl_max_abs=mr["max_abs"], rtl_p99=mr["p99"], rtl_mean=mr["mean"],
                        gold_max_abs=mg["max_abs"], gold_p99=mg["p99"], gold_mean=mg["mean"],
                        same_metrics=bool(mr == mg)))
    log("RTL keypoints: %d groups, TB %s, all bit-exact=%s (%.0fs)" %
        (len(res), "PASS" if tb_pass else "FAIL", all(r["bit_exact"] for r in res), sec))
    return res


def worst(rows, mode, hcode, it, key, fn=max):
    return fn(r[key] for r in rows if r["mode"] == mode and r["hcode"] == hcode and r["iters"] == it)


def pareto_front(points):
    front = []
    for i, (x, y, _) in enumerate(points):
        if not any((x2 <= x and y2 <= y) and (x2 < x or y2 < y) for j, (x2, y2, _) in enumerate(points) if j != i):
            front.append(i)
    return front


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--trials", type=int, default=2000, help="random vectors per (N, distribution)")
    ap.add_argument("--rtl-trials", type=int, default=150)
    ap.add_argument("--no-rtl", action="store_true")
    a = ap.parse_args()
    os.makedirs(RES_DIR, exist_ok=True)
    os.makedirs(FIG_DIR, exist_ok=True)
    plt = setup_mpl()

    rows, hist = sweep_golden(a.trials)
    keys = ["route", "iters", "n", "dist", "vectors", "max_abs", "max_abs_rand", "p99", "mean", "sum_dev", "top1",
            "top1_tie"]
    with open(os.path.join(RES_DIR, "sweep_golden.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
        wr.writeheader()
        wr.writerows(rows)

    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): int(r["cyc_min"])
           for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    part_label = syn["full"].get("part", FPGA_PART) if "full" in syn else FPGA_PART

    md = ["# 设计空间扫描（自动生成：scripts/run_sweep.py）\n",
          "每个 (N, 分布) 组合：%d 条随机向量 + 6 条边界向量，固定种子 %d；N∈{8,64,128,256}，分布∈{uniform INT8, attn=N(0,4) 量化}。"
          % (a.trials, SEED),
          "误差单位为概率，1 LSB = 1/256 = 0.003906；注：h=0.25 在随机集内可达 1.00 LSB，但在合法对抗向量（N=128/236）上超标至 1.29 LSB，详见 6.5。\n"]

    # ---------------------------------------------------------------- table A: route / h sweep
    md.append("## A. exp 路线 / 分段数 h 与 v2 架构对照\n")
    tab = []
    pts_rom, pts_lut = [], []
    route_items = [(0, 0, 4), (0, 1, 4), (0, 2, 4), (0, 3, 4), (1, 1, 4), (2, 3, 2), (4, 3, 2)]
    for mode, hcode, it in route_items:
        mx = worst(rows, mode, hcode, it, "max_abs")
        p99 = worst(rows, mode, hcode, it, "p99")
        mean = worst(rows, mode, hcode, it, "mean")
        t1 = worst(rows, mode, hcode, it, "top1_tie", min)
        r128 = [r for r in rows if r["mode"] == mode and r["hcode"] == hcode and r["iters"] == it and r["n"] == 128
                and r["dist"] == "uniform"][0]
        s = syn.get(SYN_VARIANT[(mode, hcode)], {})
        seg_s = str(ref.NSEG_OF_CODE[hcode]) if mode == 0 else ("95项直查" if mode == 2 else ("256项分解" if mode == 4 else "-"))
        tab.append([route_name(mode, hcode), it, seg_s, ROM_BITS[(mode, hcode)],
                    "%.5f" % r128["max_abs"], "%.5f" % r128["p99"], "%.5f" % mx, "%.2f" % (mx / LSB),
                    "%.5f" % p99, "%.5f" % mean, "%.2f%%" % (100 * t1),
                    "是" if (mx <= LSB and (mode, hcode) != (0, 2)) else ("扫描集内满足/定向反例超标" if (mode, hcode) == (0, 2) else "否"),
                    s.get("lut", "-"), s.get("ff", "-"), s.get("dsp", "-")])
        pts_rom.append((ROM_BITS[(mode, hcode)], mx, route_name(mode, hcode)))
        if s.get("lut"):
            bstr = ", %s BRAM" % s["bram_tile"] if float(s.get("bram_tile") or 0) > 0 else ""
            pts_lut.append((int(s["lut"]), mx, "%s\n(%s LUT, %s DSP%s)" % (route_name(mode, hcode), s["lut"], s["dsp"], bstr)))
    md.append(md_table(["路线", "NR iters", "段数/表项", "ROM(bit)", "MAX(N=128,uni)", "P99(N=128,uni)", "MAX 扫描集最坏",
                        "折合 LSB", "P99 扫描集最坏", "mean 扫描集最坏", "并列感知 top-1", "扫描集 MAX≤1 LSB", "LUT", "FF", "DSP"], tab))
    md.append("“扫描集”指本节的固定种子随机向量 + 边界向量；它是有限样本，不代表全部合法输入"
              "（`h=0.25` 即在扫描集内达标、在 6.5 的定向反例上超标）。\n")
    md.append("LUT/FF/DSP 为该路线独立综合（%s @200 MHz）后的整机资源，取自 results/synth_summary.csv。\n" % part_label)

    # ---------------------------------------------------------------- table B: iters sweep
    md.append("## B. Newton–Raphson 迭代次数扫描（原 LOD 种子 vs v2 64×16b 种子表）\n")
    tab = []
    for mode, hcode, its in ((0, 1, ITERS), (0, 3, ITERS), (1, 1, ITERS), (2, 3, (1, 2, 3, 4))):
        for it in its:
            mx = worst(rows, mode, hcode, it, "max_abs")
            theo = (1.0 / 64.0) ** (2 ** it) if mode == 2 else (0.5 ** (2 ** it))
            tab.append([route_name(mode, hcode), it, "%.2e" % theo, "%.5f" % mx, "%.2f" % (mx / LSB),
                        "%.5f" % worst(rows, mode, hcode, it, "p99"), "%.5f" % worst(rows, mode, hcode, it, "mean"),
                        "%.2f%%" % (100 * worst(rows, mode, hcode, it, "top1_tie", min)),
                        cyc.get((mode, it, 128), "-"), cyc.get((mode, it, 8), "-")])
    md.append(md_table(["路线", "iters", "NR 理论最坏相对误差", "MAX abs 全局最坏", "折合 LSB", "P99 全局最坏", "mean 全局最坏",
                        "并列感知 top-1", "cycles/vector (N=128)", "cycles/vector (N=8)"], tab))

    # ---------------------------------------------------------------- table C: per N / dist
    md.append("## C. 各 N 与分布下的误差（基线 iters=4，v2 iters=2）\n")
    tab = []
    for r in rows:
        if (r["mode"] in (0, 1) and r["iters"] == 4) or (r["mode"] in (2, 4) and r["iters"] == 2):
            tab.append([r["route"], r["n"], r["dist"], "%.5f" % r["max_abs"], "%.5f" % r["max_abs_rand"],
                        "%.5f" % r["p99"], "%.5f" % r["mean"], "%.4f" % r["sum_dev"], "%.2f%%" % (100 * r["top1_tie"])])
    tab.sort(key=lambda t: (t[0], t[1], t[2]))
    md.append(md_table(["路线", "N", "分布", "MAX abs(含边界)", "MAX abs(仅随机)", "P99", "mean", "sum_dev 均值", "并列感知 top-1"], tab))

    if not a.no_rtl:
        kp = rtl_keypoints(a.rtl_trials)
        if kp:
            with open(os.path.join(RES_DIR, "sweep_rtl_keypoints.csv"), "w", encoding="utf-8", newline="") as f:
                wr = csv.DictWriter(f, fieldnames=list(kp[0].keys()))
                wr.writeheader()
                wr.writerows(kp)
            md.append("## D. RTL 关键点复核（同一批向量过 RTL 仿真，由 RTL 输出重算指标）\n")
            md.append(md_table(["路线", "iters", "N", "分布", "向量", "RTL==golden(bit-exact)", "MAX abs (RTL)",
                                "MAX abs (golden)", "P99 (RTL)", "P99 (golden)", "指标完全一致"],
                               [[r["route"], r["iters"], r["n"], r["dist"], r["vectors"], "是" if r["bit_exact"] else "否",
                                 "%.5f" % r["rtl_max_abs"], "%.5f" % r["gold_max_abs"], "%.5f" % r["rtl_p99"],
                                 "%.5f" % r["gold_p99"], "是" if r["same_metrics"] else "否"] for r in kp]))
    with open(os.path.join(RES_DIR, "sweep_summary.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")

    # ---------------------------------------------------------------- figures
    colors = {
        "PLA h=1": "#d62728", "PLA h=0.5": "#ff7f0e", "PLA h=0.25": "#2ca02c", "PLA h=0.125": "#1f77b4",
        "i-exp": "#9467bd", "v2 Direct 95-LUT": "#17becf", "v2 Online 自然底": "#e377c2",
    }
    ncol = 2 if pts_lut else 1
    fig, axs = plt.subplots(1, ncol, figsize=(6.6 * ncol, 4.6), squeeze=False)
    ax = axs[0][0]
    for x, y, lab in pts_rom:
        mk = "^" if lab.startswith("v2") else ("s" if lab == "i-exp" else "o")
        ax.scatter([x], [y / LSB], s=95, color=colors[lab], zorder=3, marker=mk, label=lab)
        ax.annotate("%.2f" % (y / LSB), (x, y / LSB), textcoords="offset points", xytext=(6, 6), fontsize=8)
    fr = sorted(pareto_front(pts_rom), key=lambda i: pts_rom[i][0])
    ax.plot([pts_rom[i][0] for i in fr], [pts_rom[i][1] / LSB for i in fr], "k--", lw=1, label="Pareto 前沿")
    ax.axhline(1.0, color="gray", lw=1, ls=":")
    ax.set_ylim(0.85, 10)
    ax.set_xlabel("查找表 ROM 容量 (bit)")
    ax.set_ylabel("MAX abs 误差，扫描集最坏 (LSB@Q0.8)")
    ax.set_yscale("log")
    ax.set_title("(a) 误差 vs ROM 容量")
    ax.legend(fontsize=7.5, ncol=2)
    if pts_lut:
        ax = axs[0][1]
        for x, y, lab in pts_lut:
            name = lab.split("\n")[0]
            mk = "^" if name.startswith("v2") else ("s" if name == "i-exp" else "o")
            ax.scatter([x], [y / LSB], s=95, color=colors[name], zorder=3, marker=mk)
            off = {"PLA h=0.25": (-72, 18), "PLA h=0.125": (-16, -24),
                   "v2 Direct 95-LUT": (-68, 42), "i-exp": (14, 24),
                   "v2 Online 自然底": (-54, -28)}.get(name, (8, 4))
            ax.annotate(lab, (x, y / LSB), textcoords="offset points", xytext=off, fontsize=7.5,
                        arrowprops=dict(arrowstyle="-", color="#999999", lw=0.6) if name in ("PLA h=0.25", "v2 Direct 95-LUT", "PLA h=0.125", "i-exp", "v2 Online 自然底") else None)
        fr = sorted(pareto_front(pts_lut), key=lambda i: pts_lut[i][0])
        ax.plot([pts_lut[i][0] for i in fr], [pts_lut[i][1] / LSB for i in fr], "k--", lw=1, label="Pareto 前沿")
        ax.axhline(1.0, color="gray", lw=1, ls=":")
        ax.set_xlabel("整机 LUT 数（单路线综合，%s @200 MHz）" % part_label)
        ax.set_ylabel("MAX abs 误差，扫描集最坏 (LSB@Q0.8)")
        ax.set_yscale("log")
        lo, hi = ax.get_xlim()
        ax.set_xlim(lo - 70, hi + 90)
        ax.set_ylim(0.62, 11)
        ax.set_title("(b) 误差 vs 面积（含 v2 架构升级点）")
        ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_pareto.png"))
    plt.close(fig)

    fig, ax = plt.subplots(figsize=(7.2, 4.5))
    for mode, hcode, its in ((0, 1, ITERS), (0, 3, ITERS), (1, 1, ITERS), (2, 3, (1, 2, 3, 4))):
        lab = route_name(mode, hcode)
        style = "^-" if mode == 2 else "o-"
        ax.plot(its, [worst(rows, mode, hcode, it, "max_abs") / LSB for it in its], style, color=colors[lab],
                label=lab + (" (64×16b种子表)" if mode == 2 else " (原LOD)"))
    ax.axhline(1.0, color="gray", lw=1, ls=":")
    ax.set_yscale("log")
    ax.set_ylim(0.8, 120)
    ax.set_xticks(ITERS)
    ax.set_xlabel("Newton–Raphson 迭代次数 iters")
    ax.set_ylabel("MAX abs 误差，全局最坏 (LSB@Q0.8)")
    h1, l1 = ax.get_legend_handles_labels()
    h2, l2 = [], []
    if cyc:
        ax2 = ax.twinx()
        its_c = [it for it in ITERS if (0, it, 128) in cyc]
        ax2.bar([it - 0.16 for it in its_c], [cyc[(0, it, 128)] for it in its_c], width=0.3, alpha=0.18, color="k",
                label="基线 PLA 周期(N=128)")
        its_v2 = [it for it in (1, 2, 3) if (2, it, 128) in cyc]
        if its_v2:
            ax2.bar([it + 0.16 for it in its_v2], [cyc[(2, it, 128)] for it in its_v2], width=0.3, alpha=0.25,
                    color="#17becf", label="v2 直查 LUT 周期(N=128)")
        ax2.set_ylabel("cycles/vector（N=128，RTL 实测）")
        ax2.set_ylim(0, max(cyc[(0, it, 128)] for it in its_c) * 1.45)
        ax2.grid(False)
        h2, l2 = ax2.get_legend_handles_labels()
    ax.legend(h1 + h2, l1 + l2, loc="upper right", fontsize=7.5, ncol=2, framealpha=0.9)
    ax.set_title("误差与周期数 vs NR 迭代次数（64×16b 种子表将收敛点从 4 步降至 1–2 步）")
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_iters.png"))
    plt.close(fig)

    fig, axs = plt.subplots(1, 2, figsize=(12, 4.2))
    q_x = np.arange(-8 * 256, 1, dtype=np.int64)
    x = q_x / 256.0
    for mode, hcode in ROUTES:
        lab = route_name(mode, hcode)
        e = ref.exp_int(q_x, mode, hcode) / 65536.0
        axs[0].plot(x, 100 * np.abs(e - np.exp(x)) / np.exp(x), color=colors[lab], lw=1, label=lab)
    axs[0].set_yscale("log"); axs[0].set_ylim(1e-3, 100)
    axs[0].set_xlabel("x = x_i − max"); axs[0].set_ylabel("exp 相对误差 (%)")
    axs[0].set_title("(a) 整数 exp 近似的相对误差（全部 Q8.8 取值）"); axs[0].legend(fontsize=8, ncol=2)
    d = np.arange(0, 65, dtype=np.int64)
    for mode, hcode in ROUTES:
        lab = route_name(mode, hcode)
        e = ref.exp_int(-32 * d, mode, hcode) / 65536.0
        axs[1].plot(-d / 8.0, (e - np.exp(-d / 8.0)) * 65536, "o-", ms=3, color=colors[lab], lw=1, label=lab)
    axs[1].set_xlabel("x = x_i − max（INT8 可达点，步长 1/8；h=0.125 与 v2 直查 LUT 重合）")
    axs[1].set_ylabel("exp 绝对误差 (LSB@Q0.16)"); axs[1].set_yscale("symlog", linthresh=10)
    axs[1].set_title("(b) INT8 可达取值点上的 exp 绝对误差"); axs[1].legend(fontsize=8, ncol=2)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_exp_err.png"))
    plt.close(fig)

    if hist:
        fig, ax = plt.subplots(figsize=(6.6, 4.1))
        bins = np.linspace(-3, 3, 97)
        for key in ((0, 1), (0, 2), (2, 3), (1, 1)):
            if key in hist:
                lab = route_name(*key)
                ax.hist(hist[key], bins=bins, histtype="step", lw=1.4, color=colors[lab], label=lab, log=True)
        ax.axvline(-1, color="gray", ls=":", lw=1); ax.axvline(1, color="gray", ls=":", lw=1)
        ax.set_xlabel("输出误差 (定点 − FP64)，单位 LSB@Q0.8"); ax.set_ylabel("元素个数（对数）")
        ax.set_title("输出误差分布（N=128，attn 分布）"); ax.legend(fontsize=8)
        fig.tight_layout()
        fig.savefig(os.path.join(FIG_DIR, "fig_err_hist.png"))
        plt.close(fig)

    log("tables -> results/sweep_summary.md ; figures -> report/figs/fig_*.png")
    n_kp = 2 * len(DISTS) * len(KEYPOINTS)
    if not a.no_rtl and (not kp or len(kp) != n_kp or any(not r["bit_exact"] or not r["same_metrics"] for r in kp)):
        log("RTL keypoint check failed (%s of %d groups)" % (len(kp) if kp else 0, n_kp))
        sys.exit(1)


if __name__ == "__main__":
    main()
