#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
online_eval.py —— 加分项 2（online 单 pass softmax，base-2，移位 renorm）的定点误差单独评估。

  A. 定点 online（model/golden_ext.py，RTL cfg_mode=3 与之 bit-exact）对 FP base-2 softmax 的误差；
     除 uniform / attn 外，专门加入“升序到达”的输入（renorm 次数最多的最坏顺序）。
  B. renorm 截断的影响：与“不做 renorm、直接按最终 max 求和”的两遍定点参照逐元素比较。
  C. base-2 与 base-e softmax 的函数差异（说明它不是原函数的近似，使用时需把 ln2 折进输入缩放或微调）。
  D. 周期数与资源（取自 results/cycles.csv、synth_summary.csv，若已生成）。
输出：results/online_eval.md / .csv
"""
import csv
import os

import numpy as np

from common import RES_DIR, md_table, read_csv
import golden_ext as ge
import golden_model as gm
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
TRIALS = 2000
LSB = 1.0 / 256.0


def two_pass_ref(q, iters=4):
    """Same integer back end, but the sum is formed at the final scale (no renormalisation shifts)."""
    q = [int(v) for v in q]
    m = max(v >> 3 for v in q)
    s = sum(ge.T20[v & 7] >> (m - (v >> 3)) for v in q)
    acc = s >> ge.G
    r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    e = np.array([ge.T20[v & 7] >> (m - (v >> 3) + ge.G) for v in q], dtype=np.int64)
    return np.clip((e * r + (1 << 31)) >> 32, 0, 255), acc


LN2 = float(np.log(2.0))


def equiv_scale_eval(n, dist, trials):
    """P1-2: 把 1/ln2 折进上游 INT8 缩放后再走 online base-2，相对自然底 FP softmax 的实测误差。

    online 计算 softmax2(x)=softmax(x·ln2)。要逼近自然底 softmax(x)，上游需送 x/ln2，
    即 INT8 重量化 q' = clip(round(q/ln2), -128, 127)。误差来源：q' 的 INT8 舍入 + 饱和截断
    + online 定点误差。这里直接对自然底 FP softmax(q/8) 评估，检验“实数域等价”在 INT8 下的实际代价。
    """
    rng = np.random.default_rng([SEED, 91, n, ("uniform", "attn", "ascending").index(dist)])
    vecs = [v for _, v in ref.boundary_vectors(n)]
    for _ in range(trials):
        v = ref.random_vector(rng, n, "uniform" if dist == "ascending" else dist)
        vecs.append(np.sort(v) if dist == "ascending" else v)
    errs, top_s, top_t, sat = [], [], [], []
    for q in vecs:
        q = np.asarray(q, dtype=np.int64)
        qs = np.clip(np.round(q / LN2), -128, 127).astype(np.int64)   # 上游 1/ln2 重量化
        sat.append(float(np.mean(np.abs(q / LN2) > 127.5)))           # 饱和比例
        t = ge.online_trace(qs, 4)
        fp = gm.softmax_fp32(q.astype(np.float64) / gm.S_IN)          # 自然底参照
        errs.append(np.abs(t["out"] / 256.0 - fp))
        top_s.append(int(np.argmax(t["out"]) == np.argmax(fp)))
        top_t.append(int(t["out"][int(np.argmax(fp))] == t["out"].max()))
    e = np.concatenate(errs)
    return dict(n=n, dist=dist, vectors=len(vecs), max_abs=float(e.max()), max_lsb=float(e.max()) / LSB,
                p99=float(np.quantile(e, 0.99)), mean=float(e.mean()),
                top1_strict=float(np.mean(top_s)), top1_tie=float(np.mean(top_t)),
                sat_frac=float(np.mean(sat)))


def main():
    rows = []
    for n in N_LIST:
        for dist in ("uniform", "attn", "ascending"):
            rng = np.random.default_rng([SEED, 77, n, ("uniform", "attn", "ascending").index(dist)])
            vecs = [v for _, v in ref.boundary_vectors(n)]
            for _ in range(TRIALS):
                v = ref.random_vector(rng, n, "uniform" if dist == "ascending" else dist)
                vecs.append(np.sort(v) if dist == "ascending" else v)
            errs, top, rn, acc_max, d2p, dacc, de = [], [], 0, 0, 0, 0, 0.0
            for v in vecs:
                t = ge.online_trace(v, 4)
                p2 = ge.softmax2_fp(v / gm.S_IN)
                errs.append(np.abs(t["out"] / 256.0 - p2))
                top.append(int(np.argmax(t["out"]) == np.argmax(p2)))
                rn = max(rn, t["renorms"])
                acc_max = max(acc_max, t["acc"])
                o2, a2 = two_pass_ref(v)
                d2p = max(d2p, int(np.abs(o2 - t["out"]).max()))
                dacc = max(dacc, abs(a2 - t["acc"]))
                de = max(de, float(np.abs(p2 - gm.softmax_fp32(v / gm.S_IN)).max()))
            e = np.concatenate(errs)
            rows.append(dict(n=n, dist=dist, vectors=len(vecs), max_abs=float(e.max()), p99=float(np.quantile(e, 0.99)),
                             mean=float(e.mean()), top1=float(np.mean(top)), max_renorms=rn, max_acc=acc_max,
                             max_out_diff_vs_two_pass=d2p, max_acc_diff_vs_two_pass=dacc, base2_vs_base_e=de))
        print("[online_eval] N=%d done" % n, flush=True)
    # P1-2 等效缩放（1/ln2 折进上游 INT8）相对自然底 FP softmax 的实测误差
    equiv_rows = []
    for n in N_LIST:
        for dist in ("uniform", "attn", "ascending"):
            equiv_rows.append(equiv_scale_eval(n, dist, TRIALS))
    with open(os.path.join(RES_DIR, "online_equiv_scale.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(equiv_rows[0].keys()))
        wr.writeheader()
        wr.writerows(equiv_rows)
    with open(os.path.join(RES_DIR, "online_eval.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}
    md = ["# online 单 pass softmax（base-2）定点误差评估（自动生成：scripts/online_eval.py）\n",
          "## A. 定点 online vs FP base-2 softmax\n",
          "每组 %d 条随机向量 + 6 条边界向量，iters=4；“ascending”把随机向量按升序送入（每个新元素都可能触发 renorm）。\n" % TRIALS,
          md_table(["N", "到达顺序/分布", "MAX abs", "折合 LSB", "P99", "mean", "top-1", "单帧最多 renorm 次数",
                    "与两遍定点参照的最大输出差(LSB)", "acc 最大差(Q.16 LSB)"],
                   [[r["n"], r["dist"], "%.5f" % r["max_abs"], "%.2f" % (r["max_abs"] / LSB), "%.5f" % r["p99"],
                     "%.5f" % r["mean"], "%.2f%%" % (100 * r["top1"]), r["max_renorms"],
                     r["max_out_diff_vs_two_pass"], r["max_acc_diff_vs_two_pass"]] for r in rows]),
          "## B. base-2 与 base-e softmax 的函数差异\n",
          "同一批向量上 |softmax2(x) − softmax(x)| 的最大值为 %.3f：base-2 softmax 等价于 softmax(x·ln2)，"
          "不是 e 底 softmax 的近似；作为注意力归一化使用时需要把 1/ln2 折进输入缩放或像 Softermax 那样微调模型。\n"
          % max(r["base2_vs_base_e"] for r in rows),
          "## C. 等效缩放实测：1/ln2 折进上游 INT8 后 vs 自然底 FP softmax（P1-2）\n",
          "“实数域等价”不等于 INT8 下零代价。上游送 q'=clip(round(q/ln2),-128,127) 再走 online base-2，"
          "对自然底 FP softmax(q/8) 的误差包含 q' 的 INT8 舍入与饱和截断。下表为实测（iters=4，含边界向量）：\n",
          md_table(["N", "到达顺序/分布", "MAX abs", "折合 LSB", "P99", "mean", "严格 top-1", "并列感知 top-1", "上游饱和比例"],
                   [[r["n"], r["dist"], "%.5f" % r["max_abs"], "%.2f" % r["max_lsb"], "%.5f" % r["p99"],
                     "%.5f" % r["mean"], "%.2f%%" % (100 * r["top1_strict"]), "%.2f%%" % (100 * r["top1_tie"]),
                     "%.2f%%" % (100 * r["sat_frac"])] for r in equiv_rows]),
          "结论：把 1/ln2 折进上游 INT8 会引入重量化舍入与饱和截断，**不是零代价等价**。attn 分布饱和元素比例低（约 %.1f%%），"
          "但少数大幅值行的多个元素同被截断到 127，仍产生百 LSB 量级的最坏误差（mean/P99 小、MAX 大）；uniform INT8 饱和比例约 %.1f%%，"
          "误差由重量化主导。因此 base-2 路线用于自然底注意力时，要么微调模型吸收 ln2，要么保证上游缩放后不超出 INT8 动态范围"
          "（或提高上游位宽）；不能仅在实数域口头声称等价。\n"
          % (100 * max(r["sat_frac"] for r in equiv_rows if r["dist"] == "attn"),
             100 * max(r["sat_frac"] for r in equiv_rows if r["dist"] == "uniform"))]
    if any(k[0] == 3 for k in cyc):
        md.append("## D. 周期数与资源（RTL 实测 / 综合实测）\n")
        md.append(md_table(["N", "两遍 PLA cycles/vector", "online cycles/vector", "online 帧周期", "周期缩短", "吞吐提升"],
                           [[n, cyc[(0, 4, n)]["cyc_min"], cyc[(3, 4, n)]["cyc_min"], cyc[(3, 4, n)]["per_min"],
                             "%.1f%%" % (100 * (1 - int(cyc[(3, 4, n)]["per_min"]) / int(cyc[(0, 4, n)]["per_min"]))),
                             "%.2f×" % (int(cyc[(0, 4, n)]["per_min"]) / int(cyc[(3, 4, n)]["per_min"]))]
                            for n in N_LIST if (3, 4, n) in cyc and (0, 4, n) in cyc]))
        if "full" in syn and "full_online" in syn:
            a, b = syn["full"], syn["full_online"]
            md.append(md_table(["变体", "LUT", "FF", "DSP", "WNS@5ns (ns)", "总功耗(W)", "动态(W)"],
                               [["full（两遍，MVP）", a["lut"], a["ff"], a["dsp"], a["wns_ns"], a["p_total_w"], a["p_dynamic_w"]],
                                ["full_online（EN_ONLINE=1）", b["lut"], b["ff"], b["dsp"], b["wns_ns"], b["p_total_w"],
                                 b["p_dynamic_w"]]]))
    with open(os.path.join(RES_DIR, "online_eval.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    w = max(r["max_abs"] for r in rows)
    print("[online_eval] worst MAX abs = %.6f (%.2f LSB), top-1 min = %.4f -> results/online_eval.md" %
          (w, w / LSB, min(r["top1"] for r in rows)))


if __name__ == "__main__":
    main()
