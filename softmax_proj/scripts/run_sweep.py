#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_sweep.py —— 设计空间实验：h / iters 扫描表 + Pareto 图（一条命令）。

  python scripts/run_sweep.py             # golden 扫描 + RTL 关键点复核(xsim) + 出图
  python scripts/run_sweep.py --no-rtl    # 只做 golden 扫描与出图

1) golden 扫描：PLA h∈{1,0.5,0.25,0.125} 与 i-exp × NR iters∈{1..5} × N∈{8,64,128,256}
   × 分布{uniform, attn}，每组 trials 条随机向量 + 6 条边界向量，统计定点 vs FP 的
   MAX / P99 / mean / sum_dev / top-1。整数运算全部调用 golden_model 的函数（批量向量化），
   并抽样与 golden_model.softmax_fixed 逐向量核对。
2) RTL 关键点复核：对关键配置用同一批向量跑 RTL 仿真，由 RTL 输出重算误差指标，
   要求与 golden 指标完全相同（bit-exact 的直接推论，这里做独立确认）。
3) 表与图：results/sweep_*.csv/.md，report/figs/fig_pareto.png、fig_iters.png、
   fig_exp_err.png、fig_err_hist.png。面积数据取自 results/synth_summary.csv（若已综合）。
"""
import argparse
import csv
import os
import sys
import time

import numpy as np

from common import (FIG_DIR, RES_DIR, RTL_DIR, RTL_FILES, SIM_DIR, TB_DIR, md_table, read_csv, read_text,
                    setup_mpl, xsim_build, xsim_run)
import gen_vectors as gv
import golden_model as gm
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
DISTS = ["uniform", "attn"]
ROUTES = [(0, 0), (0, 1), (0, 2), (0, 3), (1, 1)]          # (mode, hcode)
ITERS = [1, 2, 3, 4, 5]
LSB = 1.0 / 256.0
ROM_BITS = {(0, 0): 512, (0, 1): 1024, (0, 2): 2048, (0, 3): 4096, (1, 1): 0}
SYN_VARIANT = {(0, 0): "pla_h1", (0, 1): "pla_h0p5", (0, 2): "pla_h0p25", (0, 3): "pla_h0p125", (1, 1): "iexp"}
KEYPOINTS = [(0, 1, 4), (0, 2, 4), (0, 0, 4), (0, 3, 4), (1, 1, 4), (0, 1, 3), (0, 2, 3), (0, 1, 2), (1, 1, 3)]


def route_name(mode, hcode):
    return "PLA h=%g" % ref.H_OF_CODE[hcode] if mode == 0 else "i-exp"


def log(msg):
    print("[sweep %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def recip_vec(acc, iters):
    """Vectorised golden_model.recip_int (checked against it below)."""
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


def fixed_batch(q, mode, hcode, iters):
    q_x = q * 32
    q_x = q_x - q_x.max(axis=1, keepdims=True)
    e_q = ref.exp_int(q_x, mode, hcode)
    acc = e_q.sum(axis=1)
    r = recip_vec(acc, iters)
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
                    out = fixed_batch(q, mode, hcode, it)
                    for i in range(0, len(q), max(1, len(q) // 12)):        # spot check vs the golden function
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
        log("golden sweep N=%d done" % n)
    # P0-1: 对抗边界向量扫描（4 类合法 INT8 反例，含奇数长度 236/255），并入全局最坏口径
    adv = ref.adversarial_vectors()
    for mode, hcode in ROUTES:
        for it in ITERS:
            for name, q in adv:
                q = np.asarray(q, dtype=np.int64)[None, :]
                p = fp_ref(q)
                out = fixed_batch(q, mode, hcode, it)
                g = gm.softmax_fixed(q[0], ref.MODE_NAME[mode], ref.H_OF_CODE[hcode], it,
                                     ref.coeffs(hcode) if mode == 0 else None)
                assert np.array_equal(g, out[0]), "adversarial sweep != golden"
                m = metrics(out, p, 1)
                m.update(mode=mode, hcode=hcode, route=route_name(mode, hcode), iters=it,
                         n=len(q[0]), dist="adversarial", vectors=1, adv_name=name)
                rows.append(m)
    log("adversarial sweep done (%d vectors x %d routes x %d iters)" % (len(adv), len(ROUTES), len(ITERS)))
    return rows, hist


def rtl_keypoints(n_trials):
    """Same vectors through the RTL; metrics recomputed from the RTL dump must equal the golden ones."""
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
    rc, sec, lp = xsim_run(wd, "snap_top", ["STIM=stim.txt", "OUT=rtl_out.txt"], "sim.log")
    tb_pass = "RESULT: PASS" in read_text(lp)
    rtl = {}
    with open(os.path.join(wd, "rtl_out.txt"), "r", encoding="ascii", errors="replace") as f:
        for line in f:
            t = line.split()
            if t:
                rtl[int(t[0])] = [int(v, 16) for v in t[1:]]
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
    """points: list of (x, y, label); smaller is better on both axes."""
    front = []
    for i, (x, y, _) in enumerate(points):
        if not any((x2 <= x and y2 <= y) and (x2 < x or y2 < y) for j, (x2, y2, _) in enumerate(points) if j != i):
            front.append(i)
    return front


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--trials", type=int, default=4000, help="random vectors per (N, distribution)")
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

    md = ["# 设计空间扫描（自动生成：scripts/run_sweep.py）\n",
          "每个 (N, 分布) 组合：%d 条随机向量 + 6 条边界向量，固定种子 %d；N∈{8,64,128,256}，分布∈{uniform INT8, attn=N(0,4) 量化}。"
          % (a.trials, SEED),
          "误差单位为概率，1 LSB = 1/256 = 0.003906；“全局最坏”指对全部 N 与分布取最坏值。\n"]

    # ---------------------------------------------------------------- table A: h sweep (iters = 4)
    md.append("## A. exp 路线 / 分段数 h 扫描（NR iters=4）\n")
    tab = []
    pts_rom, pts_lut = [], []
    for mode, hcode in ROUTES:
        mx = worst(rows, mode, hcode, 4, "max_abs")
        mxr = worst(rows, mode, hcode, 4, "max_abs_rand")
        p99 = worst(rows, mode, hcode, 4, "p99")
        mean = worst(rows, mode, hcode, 4, "mean")
        t1 = worst(rows, mode, hcode, 4, "top1", min)
        t1t = worst(rows, mode, hcode, 4, "top1_tie", min)
        r128 = [r for r in rows if r["mode"] == mode and r["hcode"] == hcode and r["iters"] == 4 and r["n"] == 128
                and r["dist"] == "uniform"][0]
        s = syn.get(SYN_VARIANT[(mode, hcode)], {})
        tab.append([route_name(mode, hcode), ref.NSEG_OF_CODE[hcode] if mode == 0 else "-", ROM_BITS[(mode, hcode)],
                    "%.5f" % r128["max_abs"], "%.5f" % r128["p99"], "%.5f" % mx, "%.2f" % (mx / LSB),
                    "%.5f" % p99, "%.5f" % mean, "%.2f%%" % (100 * t1), "%.2f%%" % (100 * t1t),
                    "是" if mx <= LSB else "否",
                    s.get("lut", "-"), s.get("ff", "-"), s.get("dsp", "-")])
        pts_rom.append((ROM_BITS[(mode, hcode)], mx, route_name(mode, hcode)))
        if s.get("lut"):
            pts_lut.append((int(s["lut"]), mx, "%s\n(%s LUT, %s DSP)" % (route_name(mode, hcode), s["lut"], s["dsp"])))
    md.append(md_table(["路线", "段数", "ROM(bit)", "MAX abs (N=128,uniform)", "P99 (N=128,uniform)", "MAX abs 全局最坏",
                        "折合 LSB", "P99 全局最坏", "mean 全局最坏", "严格 top-1 最低", "并列感知 top-1 最低", "MAX≤1 LSB", "LUT", "FF", "DSP"], tab))
    md.append("LUT/FF/DSP 为该路线单独综合（FIX_MODE/FIX_H）后的整机资源，取自 results/synth_summary.csv。"
              "“全局最坏”含 4 类对抗边界向量（P0-1）：h=0.25 在段中点合法输入上 MAX 超 1 LSB，h=0.125 全部 ≤1 LSB；"
              "严格 top-1 在 N=256 近并列输入下会偏移，并列感知 top-1 仍为 100%。\n")

    # ---------------------------------------------------------------- table B: iters sweep
    md.append("## B. Newton–Raphson 迭代次数扫描\n")
    tab = []
    for mode, hcode in ((0, 1), (0, 2), (1, 1)):
        for it in ITERS:
            mx = worst(rows, mode, hcode, it, "max_abs")
            tab.append([route_name(mode, hcode), it, "%.2e" % (0.5 ** (2 ** it)), "%.5f" % mx, "%.2f" % (mx / LSB),
                        "%.5f" % worst(rows, mode, hcode, it, "p99"), "%.5f" % worst(rows, mode, hcode, it, "mean"),
                        "%.2f%%" % (100 * worst(rows, mode, hcode, it, "top1", min)),
                        cyc.get((mode, it, 128), "-"), cyc.get((mode, it, 8), "-")])
    md.append(md_table(["路线", "iters", "NR 理论最坏相对误差", "MAX abs 全局最坏", "折合 LSB", "P99 全局最坏", "mean 全局最坏",
                        "top-1 最低", "cycles/vector (N=128, RTL 实测)", "cycles/vector (N=8, RTL 实测)"], tab))

    # ---------------------------------------------------------------- table C: per N / dist (iters=4)
    md.append("## C. 各 N 与分布下的误差（iters=4）\n")
    tab = []
    for r in rows:
        if r["iters"] == 4:
            tab.append([r["route"], r["n"], r["dist"], "%.5f" % r["max_abs"], "%.5f" % r["max_abs_rand"],
                        "%.5f" % r["p99"], "%.5f" % r["mean"], "%.4f" % r["sum_dev"],
                        "%.2f%%" % (100 * r["top1"]), "%.2f%%" % (100 * r["top1_tie"])])
    tab.sort(key=lambda t: (t[0], t[1], t[2]))
    md.append(md_table(["路线", "N", "分布", "MAX abs(含边界/对抗)", "MAX abs(仅随机)", "P99", "mean", "sum_dev 均值",
                        "严格 top-1", "并列感知 top-1"], tab))

    # ---------------------------------------------------------------- RTL key points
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
    colors = {"PLA h=1": "#d62728", "PLA h=0.5": "#ff7f0e", "PLA h=0.25": "#2ca02c", "PLA h=0.125": "#1f77b4",
              "i-exp": "#9467bd"}
    # fig_pareto: error vs ROM bits / vs LUT
    fig, axs = plt.subplots(2, 1, figsize=(6.4, 8.4))
    ax = axs[0]
    for x, y, lab in pts_rom:
        ax.scatter([x], [y / LSB], s=90, color=colors[lab], zorder=3, marker="s" if lab == "i-exp" else "o",
                   label=lab)
        ax.annotate("%.2f LSB" % (y / LSB), (x, y / LSB), textcoords="offset points",
                    xytext=(8, 6) if lab != "PLA h=0.125" else (-30, 10), fontsize=9)
    fr = sorted(pareto_front(pts_rom), key=lambda i: pts_rom[i][0])
    ax.plot([pts_rom[i][0] for i in fr], [pts_rom[i][1] / LSB for i in fr], "k--", lw=1, label="Pareto 前沿")
    ax.axhline(1.0, color="gray", lw=1, ls=":")
    ax.set_ylim(0.85, 10)
    ax.set_xlabel("系数 ROM 容量 (bit)", fontsize=10.5)
    ax.set_ylabel("MAX 误差 (LSB@Q0.8)", fontsize=10.5)
    ax.set_yscale("log")
    ax.tick_params(labelsize=10.5)
    ax.set_title("(a) 误差 vs ROM（iters=4）", fontsize=12.5)
    ax.legend(fontsize=9, loc="upper right")
    ax = axs[1]
    for x, y, lab in pts_lut:
        name = lab.split("\n")[0]
        ax.scatter([x], [y / LSB], s=90, color=colors[name], zorder=3, marker="s" if name == "i-exp" else "o",
                   label=name)
    fr = sorted(pareto_front(pts_lut), key=lambda i: pts_lut[i][0])
    ax.plot([pts_lut[i][0] for i in fr], [pts_lut[i][1] / LSB for i in fr], "k--", lw=1, label="Pareto 前沿")
    ax.axhline(1.0, color="gray", lw=1, ls=":")
    ax.set_xlabel("整机 LUT 数（单路线综合）", fontsize=10.5)
    ax.set_ylabel("MAX 误差 (LSB@Q0.8)", fontsize=10.5)
    ax.set_yscale("log")
    lo, hi = ax.get_xlim()
    ax.set_xlim(lo - 25, hi + 60)
    ax.set_ylim(0.85, 10)
    ax.tick_params(labelsize=10.5)
    ax.set_title("(b) 误差 vs 面积（iters=4）", fontsize=12.5)
    ax.legend(fontsize=9, loc="upper right")
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_pareto.png"), bbox_inches="tight")
    plt.close(fig)

    # fig_iters: error vs iters + cycles
    fig, ax = plt.subplots(figsize=(6.4, 6.0))
    for mode, hcode in ROUTES:
        lab = route_name(mode, hcode)
        ax.plot(ITERS, [worst(rows, mode, hcode, it, "max_abs") / LSB for it in ITERS], "o-", color=colors[lab],
                label=lab.replace("PLA ", "").replace(" MAX", ""))
    ax.plot(ITERS, [worst(rows, 0, 2, it, "p99") / LSB for it in ITERS], "x:", color=colors["PLA h=0.25"],
            label="h=0.25 P99")
    ax.axhline(1.0, color="gray", lw=1, ls=":")
    ax.set_yscale("log")
    ax.set_xticks(ITERS)
    ax.set_xlabel("NR 迭代次数 iters", fontsize=16)
    ax.set_ylabel("MAX 误差 (LSB@Q0.8)", fontsize=16)
    ax.tick_params(labelsize=16)
    if cyc:
        ax2 = ax.twinx()
        its = [it for it in ITERS if (0, it, 128) in cyc]
        ax2.bar(its, [cyc[(0, it, 128)] for it in its], width=0.35, alpha=0.18, color="k")
        ax2.set_ylabel("cycles/vector (N=128)", fontsize=14)
        ax2.tick_params(labelsize=16)
        ax2.set_ylim(0, max(cyc[(0, it, 128)] for it in its) * 1.25)
        ax2.grid(False)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.16), fontsize=13, ncol=3, frameon=False)
    ax.set_title("误差 vs NR 迭代次数", fontsize=20)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_iters.png"), bbox_inches="tight")
    plt.close(fig)

    # fig_exp_err: relative error of the integer exp approximations
    fig, axs = plt.subplots(2, 1, figsize=(6.4, 7.8))
    q_x = np.arange(-8 * 256, 1, dtype=np.int64)
    x = q_x / 256.0
    lines = []
    for mode, hcode in ROUTES:
        lab = route_name(mode, hcode)
        e = ref.exp_int(q_x, mode, hcode) / 65536.0
        ln, = axs[0].plot(x, 100 * np.abs(e - np.exp(x)) / np.exp(x), color=colors[lab], lw=1, label=lab)
        lines.append(ln)
    axs[0].set_yscale("log")
    axs[0].set_ylim(1e-3, 100)
    axs[0].set_xlabel("x = x_i − max", fontsize=10.5)
    axs[0].set_ylabel("相对误差 (%)", fontsize=10.5)
    axs[0].tick_params(labelsize=10.5)
    axs[0].set_title("(a) 整数 exp 的相对误差", fontsize=12.5)
    d = np.arange(0, 65, dtype=np.int64)
    for mode, hcode in ROUTES:
        lab = route_name(mode, hcode)
        e = ref.exp_int(-32 * d, mode, hcode) / 65536.0
        axs[1].plot(-d / 8.0, (e - np.exp(-d / 8.0)) * 65536, "o-", ms=3, color=colors[lab], lw=1, label=lab)
    axs[1].set_xlabel("x = x_i − max（步长 1/8）", fontsize=10.5)
    axs[1].set_ylabel("绝对误差 (LSB@Q0.16)", fontsize=10.5)
    axs[1].set_yscale("symlog", linthresh=10)
    axs[1].tick_params(labelsize=10.5)
    axs[1].set_title("(b) INT8 可达点的绝对误差", fontsize=12.5)
    fig.legend(lines, [ln.get_label() for ln in lines], loc="lower center", ncol=3, fontsize=9, frameon=False)
    fig.tight_layout(rect=(0, 0.07, 1, 1))
    fig.savefig(os.path.join(FIG_DIR, "fig_exp_err.png"), bbox_inches="tight")
    plt.close(fig)

    # fig_err_hist: output error histogram, N=128 attn, iters=4
    if hist:
        fig, ax = plt.subplots(figsize=(6.4, 5.6))
        bins = np.linspace(-3, 3, 97)
        for key in ((0, 1), (0, 2), (1, 1)):
            lab = route_name(*key)
            ax.hist(hist[key], bins=bins, histtype="step", lw=1.3, color=colors[lab],
                    label=lab.replace("PLA ", ""), log=True)
        ax.axvline(-1, color="gray", ls=":", lw=1)
        ax.axvline(1, color="gray", ls=":", lw=1)
        ax.set_xlabel("误差 (LSB@Q0.8)", fontsize=16)
        ax.set_ylabel("元素个数（对数）", fontsize=16)
        ax.tick_params(labelsize=16)
        ax.set_title("输出误差分布（attn，N=128）", fontsize=20)
        ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.14), fontsize=14, ncol=3, frameon=False)
        fig.tight_layout()
        fig.savefig(os.path.join(FIG_DIR, "fig_err_hist.png"), bbox_inches="tight")
        plt.close(fig)

    log("tables -> results/sweep_summary.md ; figures -> report/figs/fig_pareto.png, fig_iters.png, fig_exp_err.png, fig_err_hist.png")
    if not a.no_rtl and (not kp or any(not r["bit_exact"] or not r["same_metrics"] for r in kp)):
        log("RTL keypoint check failed")
        sys.exit(1)


if __name__ == "__main__":
    main()
