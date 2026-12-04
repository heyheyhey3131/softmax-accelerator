#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
pv_eval.py —— P1-4 下游 PV 误差传播：Q0.8 概率经 O = P·V 后对真实注意力输出的影响。

softmax 输出 P 的量化误差（逐元素 MAX≤1 LSB、行和偏差常规约 1.9%、online 约 4.2%、
极端 knife-edge 构造可达 +49.6%）会传播到注意力输出 O = P·V。本脚本直接评估：
  O_fp    = P_fp · V      （P_fp 为高精度浮点 softmax）
  O_fixed = (P_q/256) · V （P_q 为定点 Q0.8 输出，与 RTL bit-exact 的 golden 一致）
指标：相对 L2 误差 ||O_fixed−O_fp||_F / ||O_fp||_F，以及逐行余弦相似度。
路线：PLA h=0.125（验收）/0.25/0.5、online base-2（参照为 base-2 FP）、以及 4 类对抗行。
V 为随机 N×d（d=64，典型 head 维度），分数行取 attn=N(0,4) 量化与 uniform INT8。
不改 RTL/golden；纯下游数值实验。输出 results/pv_eval.md / pv_eval.csv。
"""
import csv
import os

import numpy as np

from common import RES_DIR, md_table
import golden_model as gm
import golden_ext as ge
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
TRIALS = 512
D_HEAD = 64
LSB = 1.0 / 256.0


def pv_metrics(o_fix, o_fp):
    num = np.linalg.norm(o_fix - o_fp)
    den = np.linalg.norm(o_fp)
    rel_l2 = float(num / den) if den > 0 else 0.0
    a = o_fix / np.maximum(np.linalg.norm(o_fix, axis=1, keepdims=True), 1e-12)
    b = o_fp / np.maximum(np.linalg.norm(o_fp, axis=1, keepdims=True), 1e-12)
    cos = float(np.mean(np.sum(a * b, axis=1)))
    cos_min = float(np.min(np.sum(a * b, axis=1)))
    return rel_l2, cos, cos_min


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    rows = []
    for n in N_LIST:
        rng = np.random.default_rng([SEED, 31337, n])
        V = rng.normal(0.0, 1.0, (n, D_HEAD)).astype(np.float64)
        for dist in ("attn", "uniform"):
            q = np.stack([ref.random_vector(rng, n, dist) for _ in range(TRIALS)]).astype(np.int64)
            x = q.astype(np.float64) / gm.S_IN
            e = np.exp(x - x.max(axis=1, keepdims=True))
            p_fp = e / e.sum(axis=1, keepdims=True)        # 逐行自然底 FP softmax
            o_fp = p_fp @ V
            for h, hc in ((0.125, 3), (0.25, 2), (0.5, 1)):
                pq = np.stack([gm.softmax_fixed(qq, "pla", h, 4, ref.coeffs(hc)) for qq in q])
                rel, cos, cmin = pv_metrics(pq / 256.0 @ V, o_fp)
                sd = float(np.mean(np.abs(pq.sum(axis=1) / 256.0 - 1.0)))
                rows.append(dict(route="PLA h=%g" % h, n=n, dist=dist, vectors=TRIALS, d=D_HEAD,
                                 rel_l2=rel, cos_mean=cos, cos_min=cmin, sum_dev_mean=sd))
            # online base-2：参照为 base-2 FP softmax（函数不同，单独口径）
            p2_fp = np.stack([ge.softmax2_fp(xx) for xx in x])
            o2_fp = p2_fp @ V
            pq2 = np.stack([ge.online_trace(qq, 4)["out"] for qq in q])
            rel, cos, cmin = pv_metrics(pq2 / 256.0 @ V, o2_fp)
            sd = float(np.mean(np.abs(pq2.sum(axis=1) / 256.0 - 1.0)))
            rows.append(dict(route="online base-2", n=n, dist=dist, vectors=TRIALS, d=D_HEAD,
                             rel_l2=rel, cos_mean=cos, cos_min=cmin, sum_dev_mean=sd))
        print("[pv_eval] N=%d done" % n, flush=True)

    # 对抗行（含极端 knife-edge 行和）对 PV 的影响：单行 + 随机 V
    adv_rows = []
    for name, q in ref.adversarial_vectors():
        n = len(q)
        rng = np.random.default_rng([SEED, 77, n])
        V = rng.normal(0.0, 1.0, (n, D_HEAD)).astype(np.float64)
        x = q.astype(np.float64) / gm.S_IN
        p_fp = gm.softmax_fp32(x)
        o_fp = (p_fp @ V)[None, :]
        for h, hc in ((0.125, 3), (0.25, 2)):
            pq = gm.softmax_fixed(q, "pla", h, 4, ref.coeffs(hc))[None, :]
            rel, cos, cmin = pv_metrics(pq / 256.0 @ V, o_fp)
            adv_rows.append(dict(name=name, n=n, route="PLA h=%g" % h,
                                 sum_q=float(pq.sum()) / 256.0, rel_l2=rel, cos=cmin))

    with open(os.path.join(RES_DIR, "pv_eval.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    md = ["# 下游 PV 误差传播（自动生成：scripts/pv_eval.py，P1-4）\n",
          "O = P·V，V 为随机 N×%d（head 维度），分数行 %d 条/组；定点 P 与 RTL bit-exact 的 golden 一致。" % (D_HEAD, TRIALS),
          "相对 L2 = ||O_fixed−O_fp||_F / ||O_fp||_F；余弦为逐行 cos(O_fixed,O_fp) 的均值/最小值。",
          "PLA 参照自然底 FP softmax；online base-2 参照 base-2 FP softmax（函数不同，单独口径，不与自然底混算）。\n",
          md_table(["路线", "N", "分布", "向量", "相对 L2 误差", "余弦均值", "余弦最小", "行和偏差均值"],
                   [[r["route"], r["n"], r["dist"], r["vectors"], "%.4f" % r["rel_l2"],
                     "%.5f" % r["cos_mean"], "%.5f" % r["cos_min"], "%.4f" % r["sum_dev_mean"]] for r in rows]),
          "对抗行（单行，含极端 knife-edge 行和）对 PV 的影响：\n",
          md_table(["反例", "N", "路线", "Q0.8 输出和", "相对 L2 误差", "余弦"],
                   [[r["name"], r["n"], r["route"], "%.4f" % r["sum_q"], "%.4f" % r["rel_l2"], "%.5f" % r["cos"]]
                    for r in adv_rows]),
          "结论：常规 attn/uniform 行上，Q0.8 量化经 PV 平均后相对 L2 误差为百分之几量级、余弦≈1，"
          "行和偏差被 V 的随机方向部分平均掉；极端 knife-edge 行（输出和 1.4961）的 PV 误差显著放大，"
          "说明“行和≈1”的常规口径不能外推到全部合法输入。需要严格归一的下游应启用余数吸收或更高输出位宽"
          "（见 limitations.md / 报告 6.5），而非默认 Q0.8 通路。\n"]
    with open(os.path.join(RES_DIR, "pv_eval.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md))
    print("[pv_eval] -> results/pv_eval.md")
    for r in rows:
        if r["n"] == 128:
            print("  %-14s N=128 %-7s relL2=%.4f cos=%.5f sumdev=%.4f" %
                  (r["route"], r["dist"], r["rel_l2"], r["cos_mean"], r["sum_dev_mean"]))


if __name__ == "__main__":
    main()
