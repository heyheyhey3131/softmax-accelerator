#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
online_eval.py —— 单遍 Online Softmax 专项精度与性能评估：
  A. 基线 online(base-2, model/golden_ext.py) 对 FP base-2 softmax 的误差；
  B. base-2 与 base-e 函数差异，以及“把 1/ln2 折进上游 INT8 缩放再走 base-2”相对自然底 FP 的实测误差（P1-2）；
  C. v2 自然底 online(e^(q/8)=2^k·M, model/golden_v2.py) 相对同一自然底 FP64 Softmax 的精度（N=8,49,64,128,256）；
  D. 周期数、吞吐与综合资源对照（基线两遍 PLA vs 基线 base-2 online vs v2 直查 LUT vs v2 自然底 online）。
输出：results/online_eval.md / .csv / online_nat_eval.csv
"""
import csv
import math
import os

import numpy as np

from common import RES_DIR, md_table, read_csv
import golden_ext as ge
import golden_model as gm
import golden_v2 as g2
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
V2_N_LIST = [8, 49, 64, 128, 256]
TRIALS = 2000
LSB = 1.0 / 256.0
INV_LN2 = 1.0 / math.log(2.0)


def two_pass_ref_b2(q, iters=4):
    q = [int(v) for v in q]
    m = max(v >> 3 for v in q)
    s = sum(ge.T20[v & 7] >> (m - (v >> 3)) for v in q)
    acc = s >> ge.G
    r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    e = np.array([ge.T20[v & 7] >> (m - (v >> 3) + ge.G) for v in q], dtype=np.int64)
    return np.clip((e * r + (1 << 31)) >> 32, 0, 255), acc


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    # ------------------------------------------------------------ A & B: legacy base-2 + 1/ln2 prescale test
    rows = []
    prescale_rows = []
    for n in N_LIST:
        for dist in ("uniform", "attn", "ascending"):
            rng = np.random.default_rng([SEED, 77, n, ("uniform", "attn", "ascending").index(dist)])
            vecs = [v for _, v in ref.boundary_vectors(n)]
            for _ in range(TRIALS):
                v = ref.random_vector(rng, n, "uniform" if dist == "ascending" else dist)
                vecs.append(np.sort(v) if dist == "ascending" else v)
            errs, top, top_tie, rn, acc_max, d2p, dacc, de = [], [], [], 0, 0, 0, 0, 0.0
            pre_errs, pre_top_tie = [], []
            for v in vecs:
                t = ge.online_trace(v, 4)
                p2 = ge.softmax2_fp(v / gm.S_IN)
                pe = gm.softmax_fp32(v / gm.S_IN)
                errs.append(np.abs(t["out"] / 256.0 - p2))
                am2 = int(np.argmax(p2))
                top.append(int(np.argmax(t["out"]) == am2))
                top_tie.append(int(t["out"][am2] == t["out"].max()))
                rn = max(rn, t["renorms"])
                acc_max = max(acc_max, t["acc"])
                o2, a2 = two_pass_ref_b2(v)
                d2p = max(d2p, int(np.abs(o2 - t["out"]).max()))
                dacc = max(dacc, abs(a2 - t["acc"]))
                de = max(de, float(np.abs(p2 - pe).max()))
                # P1-2 test: fold 1/ln2 into upstream INT8 quantization -> feed base-2 online -> compare vs natural-base FP
                q_scaled = np.clip(np.round(v.astype(np.float64) * INV_LN2), -128, 127).astype(np.int64)
                tp = ge.online_trace(q_scaled, 4)
                pre_errs.append(np.abs(tp["out"] / 256.0 - pe))
                ame = int(np.argmax(pe))
                pre_top_tie.append(int(tp["out"][ame] == tp["out"].max()))
            e = np.concatenate(errs)
            rows.append(dict(n=n, dist=dist, vectors=len(vecs), max_abs=float(e.max()), p99=float(np.quantile(e, 0.99)),
                             mean=float(e.mean()), top1=float(np.mean(top)), top1_tie=float(np.mean(top_tie)),
                             max_renorms=rn, max_acc=acc_max,
                             max_out_diff_vs_two_pass=d2p, max_acc_diff_vs_two_pass=dacc, base2_vs_base_e=de))
            ep = np.concatenate(pre_errs)
            prescale_rows.append(dict(n=n, dist=dist, max_lsb=float(ep.max()) / LSB,
                                      p99_lsb=float(np.quantile(ep, 0.99)) / LSB,
                                      top1_tie=float(np.mean(pre_top_tie))))
        print("[online_eval] legacy base-2 N=%d done" % n, flush=True)

    with open(os.path.join(RES_DIR, "online_eval.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    # ------------------------------------------------------------ C: v2 Natural-Base Online vs FP64 base-e Softmax
    nat_rows = []
    for n in V2_N_LIST:
        for dist in ("uniform", "attn", "ascending"):
            rng = np.random.default_rng([SEED, 88, n, ("uniform", "attn", "ascending").index(dist)])
            vecs = [v for _, v in ref.boundary_vectors(n)]
            for _ in range(TRIALS):
                v = ref.random_vector(rng, n, "uniform" if dist == "ascending" else dist)
                vecs.append(np.sort(v) if dist == "ascending" else v)
            errs, top, top_tie, sumdev, rn, max_up = [], [], [], [], 0, 0
            for v in vecs:
                t = g2.online_nat_trace(v, iters=2, use_seed_lut=True)
                pe = gm.softmax_fp32(v / gm.S_IN)
                errs.append(np.abs(t["out"] / 256.0 - pe))
                ame = int(np.argmax(pe))
                top.append(int(np.argmax(t["out"]) == ame))
                top_tie.append(int(t["out"][ame] == t["out"].max()))
                sumdev.append(abs(float(t["out"].sum()) / 256.0 - 1.0))
                rn = max(rn, t["renorms"])
                max_up = max(max_up, t["max_up"])
            e = np.concatenate(errs)
            nat_rows.append(dict(n=n, dist=dist, vectors=len(vecs), max_abs=float(e.max()),
                                 max_lsb=float(e.max()) / LSB, p99=float(np.quantile(e, 0.99)),
                                 mean=float(e.mean()), sum_dev_mean=float(np.mean(sumdev)),
                                 top1=float(np.mean(top)), top1_tie=float(np.mean(top_tie)),
                                 max_renorms=rn, max_up=max_up))
        print("[online_eval] v2 natural-base online N=%d done" % n, flush=True)

    with open(os.path.join(RES_DIR, "online_nat_eval.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(nat_rows[0].keys()))
        wr.writeheader()
        wr.writerows(nat_rows)

    cyc = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in read_csv(os.path.join(RES_DIR, "cycles.csv"))}
    syn = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}

    md = ["# online 单 pass softmax 定点误差与架构评估（自动生成：scripts/online_eval.py）\n",
          "#### A. 基线 online（base-2）vs FP base-2 softmax\n",
          "每组 %d 条随机向量 + 6 条边界向量，iters=4；“ascending”为最坏升序到达顺序。\n" % TRIALS,
          md_table(["N", "到达顺序/分布", "MAX abs", "折合 LSB", "P99", "mean", "top-1(并列感知)", "单帧最多 renorm",
                    "与两遍参照最大差(LSB)", "acc 最大差(Q.16)"],
                   [[r["n"], r["dist"], "%.5f" % r["max_abs"], "%.2f" % (r["max_abs"] / LSB), "%.5f" % r["p99"],
                     "%.5f" % r["mean"], "%.2f%%" % (100 * r["top1_tie"]), r["max_renorms"],
                     r["max_out_diff_vs_two_pass"], r["max_acc_diff_vs_two_pass"]] for r in rows]),
          "#### B. base-2 与自然底 softmax 差异及 1/ln2 预缩放实测\n",
          "直接比较 `|softmax2(x) - softmax(x)|` 最大差达 **%.3f**。进一步实测将 `1/ln2` 折入上游 INT8 量化"
          "（`q' = clip(round(q/ln2), -128, 127)`）后再走 base-2 online、相对自然底 FP64 Softmax 的实际误差：\n"
          % max(r["base2_vs_base_e"] for r in rows),
          md_table(["N", "分布", "1/ln2 预缩放+base-2 MAX(LSB)", "P99(LSB)", "并列感知 top-1"],
                   [[r["n"], r["dist"], "%.2f" % r["max_lsb"], "%.2f" % r["p99_lsb"],
                     "%.2f%%" % (100 * r["top1_tie"])] for r in prescale_rows if r["dist"] in ("uniform", "attn")]),
          "实测表明：在 INT8 输入位宽下，把 `1/ln2` 折入上游量化会因 INT8 饱和截断（`±128` 处动态范围压缩约 1.44×）与舍入误差，"
          "导致相对自然底 Softmax 出现高达 **%.2f LSB** 的偏差，无法无损替代自然底 Softmax。\n"
          % max(r["max_lsb"] for r in prescale_rows),
          "#### C. v2 自然底单遍 Online（e^(q/8)=2^k·M + 64×16-bit 无减法种子表 NR）vs 自然底 FP64 Softmax\n",
          "v2 采用 `256×26-bit` 单口分解表（LOAD/OUT 复用）直接表达自然底指数 `e^(q/8)=2^k·M`，6-bit 指数差上限 46，"
          "配合 64×16-bit 无减法种子表 1~2 步 NR，无需任何上游缩放或微调，直接对同一自然底 FP64 Softmax 评估：\n",
          md_table(["N", "到达顺序/分布", "向量数", "MAX abs", "折合 LSB", "P99", "mean", "sum_dev 均值",
                    "top-1(并列感知)", "单帧最多 renorm", "最大指数差"],
                   [[r["n"], r["dist"], r["vectors"], "%.5f" % r["max_abs"], "%.2f" % r["max_lsb"],
                     "%.5f" % r["p99"], "%.5f" % r["mean"], "%.4f" % r["sum_dev_mean"],
                     "%.2f%%" % (100 * r["top1_tie"]), r["max_renorms"], r["max_up"]] for r in nat_rows])]

    if any(k[0] == 4 for k in cyc) and any(k[0] == 0 for k in cyc):
        md.append("#### D. 周期数与资源对照（RTL 实测 / Vivado 布局布线实测）\n")
        md.append(md_table(["N", "基线 PLA(4NR)", "基线 base-2(4NR)", "v2 直查 LUT(2NR)", "v2 自然底 Online(2NR)",
                            "v2 自然底 Online(1NR)", "2NR 周期缩减", "1NR 吞吐提升"],
                           [[n,
                             cyc.get((0, 4, n), {}).get("per_min", "-"),
                             cyc.get((3, 4, n), {}).get("per_min", "-"),
                             cyc.get((2, 2, n), {}).get("per_min", "-"),
                             cyc.get((4, 2, n), {}).get("per_min", "-"),
                             cyc.get((4, 1, n), {}).get("per_min", "-"),
                             ("%.1f%%" % (100 * (1 - int(cyc[(4, 2, n)]["per_min"]) / int(cyc[(0, 4, n)]["per_min"]))))
                             if (4, 2, n) in cyc and (0, 4, n) in cyc else "-",
                             ("%.2f×" % (int(cyc[(0, 4, n)]["per_min"]) / int(cyc[(4, 1, n)]["per_min"])))
                             if (4, 1, n) in cyc and (0, 4, n) in cyc else "-"]
                            for n in V2_N_LIST if (4, 2, n) in cyc]))
        comp_vars = [v for v in ("full", "full_online", "v2_direct_seed2", "v2_online_nat", "v2_full") if v in syn]
        if comp_vars:
            md.append(md_table(["变体", "LUT", "FF", "DSP", "OOC WNS@5ns", "片内 reg2reg WNS", "总功耗(W)", "动态(W)"],
                               [[v, syn[v]["lut"], syn[v]["ff"], syn[v]["dsp"], syn[v]["wns_ns"],
                                 syn[v].get("int_wns_ns", "-"), syn[v]["p_total_w"], syn[v]["p_dynamic_w"]]
                                for v in comp_vars]))
    with open(os.path.join(RES_DIR, "online_eval.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    w_nat = max(r["max_abs"] for r in nat_rows)
    print("[online_eval] v2 natural-base online worst MAX = %.6f (%.2f LSB), tie-top1 min = %.2f%% -> results/online_eval.md" %
          (w_nat, w_nat / LSB, 100 * min(r["top1_tie"] for r in nat_rows)))


if __name__ == "__main__":
    main()
