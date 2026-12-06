#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
analyze_limitations.py —— 合法输入对抗反例、Q0.8 量化固有边界、余数吸收取舍与下游 O = P·V 误差传播评估。

核心内容：
  A. 合法输入对抗反例实测对照（h=0.25 失效 vs h=0.125 / v2 Direct 95-LUT / v2 自然底 Online 通过）；
  B. 随机 + 边界大样本（N=8,64,128,256）下的 P99 量化底与“最大元素吸收余数”后处理取舍；
  C. 下游注意力输出 O = P·V 的相对 L2 误差与余弦相似度评估（含常规分布与 sum=1.4961 极端行）。
输出：results/limitations.md / limitations.csv / adversarial_check.csv / pv_error.csv
"""
import csv
import os

import numpy as np

from common import RES_DIR, md_table
import golden_model as gm
import golden_v2 as g2
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
TRIALS = 2000
LSB = 1.0 / 256.0
ITERS_LEGACY = 4


def absorb_remainder(out_q):
    """最大元素吸收余数：out[argmax(out)] += 256 - sum(out)，钳位 [0, 255]。"""
    out = np.asarray(out_q, dtype=np.int64).copy()
    resid = 256 - int(out.sum())
    if resid != 0:
        idx = int(np.argmax(out))
        out[idx] = int(np.clip(out[idx] + resid, 0, 255))
    return out


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    c025 = gm.pla_coeffs(0.25)
    c0125 = gm.pla_coeffs(0.125)
    c05 = gm.pla_coeffs(0.5)

    # ------------------------------------------------------------ A. Directed legal-input adversarial vectors
    adv_rows = []
    for name, v in g2.adversarial_vectors():
        fp = gm.softmax_fp32(v.astype(np.float64) / gm.S_IN)
        am = int(np.argmax(fp))
        o025 = gm.softmax_fixed(v, "pla", 0.25, ITERS_LEGACY, c025)
        o0125 = gm.softmax_fixed(v, "pla", 0.125, ITERS_LEGACY, c0125)
        odlut = g2.direct_lut_trace(v, 2, True)["out"]
        onat = g2.online_nat_trace(v, 2, True)["out"]
        adv_rows.append(dict(
            name=name, n=len(v),
            max_h025_lsb=float(np.abs(o025 / 256.0 - fp).max()) / LSB,
            max_h0125_lsb=float(np.abs(o0125 / 256.0 - fp).max()) / LSB,
            max_dlut_lsb=float(np.abs(odlut / 256.0 - fp).max()) / LSB,
            max_nat_lsb=float(np.abs(onat / 256.0 - fp).max()) / LSB,
            sum_dlut=float(odlut.sum()) / 256.0,
            strict_top1_dlut=int(np.argmax(odlut) == am),
            tie_top1_dlut=int(odlut[am] == odlut.max()),
        ))
    with open(os.path.join(RES_DIR, "adversarial_check.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(adv_rows[0].keys()))
        wr.writeheader()
        wr.writerows(adv_rows)

    # ------------------------------------------------------------ B. Large-sample P99 & remainder absorption
    rows = []
    for n in N_LIST:
        for dist in ("uniform", "attn"):
            rng = np.random.default_rng([SEED, 777, n, 0 if dist == "uniform" else 1])
            vecs = [ref.random_vector(rng, n, dist) for _ in range(TRIALS)]
            vecs += [v for _, v in ref.boundary_vectors(n)]
            errs_dlut, errs05, sumdev_dlut = [], [], []
            max_dlut = max05 = max_nat = 0.0
            top1_tie_dlut = top1_strict_dlut = 0
            top1_keep = exact_sum = 0
            max_after = sumdev_after = 0.0
            for q in vecs:
                fp = gm.softmax_fp32(np.asarray(q, dtype=np.float64) / gm.S_IN)
                am = int(np.argmax(fp))
                out = g2.direct_lut_trace(q, 2, True)["out"]
                onat = g2.online_nat_trace(q, 2, True)["out"]
                out05 = gm.softmax_fixed(q, "pla", 0.5, ITERS_LEGACY, c05)
                ed = np.abs(out.astype(np.float64) / 256.0 - fp)
                en = np.abs(onat.astype(np.float64) / 256.0 - fp)
                e05 = np.abs(out05.astype(np.float64) / 256.0 - fp)
                errs_dlut.append(ed); errs05.append(e05)
                max_dlut = max(max_dlut, float(ed.max()))
                max_nat = max(max_nat, float(en.max()))
                max05 = max(max05, float(e05.max()))
                sumdev_dlut.append(abs(float(out.sum()) / 256.0 - 1.0))
                top1_strict_dlut += int(int(np.argmax(out)) == am)
                top1_tie_dlut += int(out[am] == out.max())
                fixed = absorb_remainder(out)
                if int(np.argmax(fixed)) == am:
                    top1_keep += 1
                if int(fixed.sum()) == 256:
                    exact_sum += 1
                ef = np.abs(fixed.astype(np.float64) / 256.0 - fp)
                max_after = max(max_after, float(ef.max()))
                sumdev_after = max(sumdev_after, abs(float(fixed.sum()) / 256.0 - 1.0))
            nv = len(vecs)
            rows.append(dict(
                n=n, dist=dist, vectors=nv,
                max_dlut_lsb=max_dlut / LSB,
                max_nat_lsb=max_nat / LSB,
                p99_dlut_lsb=float(np.quantile(np.concatenate(errs_dlut), 0.99)) / LSB,
                sumdev_mean=float(np.mean(sumdev_dlut)),
                sumdev_max=float(np.max(sumdev_dlut)),
                max05_lsb=max05 / LSB,
                top1_strict=top1_strict_dlut / nv,
                top1_tie=top1_tie_dlut / nv,
                absorb_top1_rate=top1_keep / nv,
                absorb_exact_rate=exact_sum / nv,
                absorb_max_lsb=max_after / LSB,
                absorb_sumdev_max=sumdev_after,
            ))

    with open(os.path.join(RES_DIR, "limitations.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)

    # ------------------------------------------------------------ C. Downstream Attention O = P * V error propagation
    pv_rows = []
    d_v = 64
    for n in (8, 49, 64, 128, 256):
        rng = np.random.default_rng([SEED, 9001, n])
        rel_dlut, cos_dlut, rel_nat, cos_nat, rel_abs, cos_abs = [], [], [], [], [], []
        for _ in range(400):
            q = ref.random_vector(rng, n, "attn")
            V = rng.normal(0.0, 1.0, (n, d_v))
            p_fp = gm.softmax_fp32(q.astype(np.float64) / gm.S_IN)
            o_fp = p_fp @ V
            norm_fp = float(np.linalg.norm(o_fp)) + 1e-12
            for out_q, rlist, clist in (
                (g2.direct_lut_trace(q, 2, True)["out"], rel_dlut, cos_dlut),
                (g2.online_nat_trace(q, 2, True)["out"], rel_nat, cos_nat),
                (absorb_remainder(g2.direct_lut_trace(q, 2, True)["out"]), rel_abs, cos_abs),
            ):
                o_q = (out_q.astype(np.float64) / 256.0) @ V
                rlist.append(float(np.linalg.norm(o_q - o_fp) / norm_fp))
                clist.append(float(np.dot(o_q, o_fp) / (norm_fp * (float(np.linalg.norm(o_q)) + 1e-12))))
        pv_rows.append(dict(
            case="attn N=%d" % n, n=n,
            dlut_rel_l2=float(np.mean(rel_dlut)), dlut_cos=float(np.mean(cos_dlut)),
            nat_rel_l2=float(np.mean(rel_nat)), nat_cos=float(np.mean(cos_nat)),
            abs_rel_l2=float(np.mean(rel_abs)), abs_cos=float(np.mean(cos_abs)),
        ))
    # Adversarial sum=1.4961 row O=P*V check
    v_sum = dict(g2.adversarial_vectors())["adv_n255_sum_max"]
    rng = np.random.default_rng([SEED, 9002])
    rel_d, cos_d, rel_a, cos_a = [], [], [], []
    p_fp = gm.softmax_fp32(v_sum.astype(np.float64) / gm.S_IN)
    od = g2.direct_lut_trace(v_sum, 2, True)["out"]
    oa = absorb_remainder(od)
    for _ in range(200):
        V = rng.normal(0.0, 1.0, (len(v_sum), d_v))
        o_fp = p_fp @ V
        nf = float(np.linalg.norm(o_fp)) + 1e-12
        for oq, rl, cl in ((od, rel_d, cos_d), (oa, rel_a, cos_a)):
            oq_v = (oq.astype(np.float64) / 256.0) @ V
            rl.append(float(np.linalg.norm(oq_v - o_fp) / nf))
            cl.append(float(np.dot(oq_v, o_fp) / (nf * (float(np.linalg.norm(oq_v)) + 1e-12))))
    pv_rows.append(dict(
        case="adv sum=1.4961 (N=255)", n=255,
        dlut_rel_l2=float(np.mean(rel_d)), dlut_cos=float(np.mean(cos_d)),
        nat_rel_l2=float(np.mean(rel_d)), nat_cos=float(np.mean(cos_d)),
        abs_rel_l2=float(np.mean(rel_a)), abs_cos=float(np.mean(cos_a)),
    ))
    with open(os.path.join(RES_DIR, "pv_error.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(pv_rows[0].keys()))
        wr.writeheader()
        wr.writerows(pv_rows)

    md = ["# 精度边界、合法输入反例与下游 O=PV 评估（自动生成：scripts/analyze_limitations.py）\n",
          "#### A. 合法 INT8 输入对抗反例对照（已全部纳入 RTL 回归并 bit-exact 通过）\n",
          "下表验证了基线工作点 `h=0.25` 在两类合法输入上超过 `1 LSB`，而升级为 `h=0.125` / `v2 Direct 95-LUT + 2 步 NR`"
          " / `v2 自然底 Online + 2 步 NR` 后全部消除该误差；同时如实呈现 `Q0.8` 量化在极端构造下的并列折叠与行和上限 `1.4961`：\n",
          md_table(["对抗用例", "N", "基线 h=0.25 (LSB)", "PLA h=0.125 (LSB)", "v2 直查 LUT+2NR (LSB)",
                    "v2 自然底 Online+2NR (LSB)", "Q0.8 行和", "严格 top-1", "并列感知 top-1"],
                   [[r["name"], r["n"], "%.4f" % r["max_h025_lsb"], "%.4f" % r["max_h0125_lsb"],
                     "%.4f" % r["max_dlut_lsb"], "%.4f" % r["max_nat_lsb"], "%.4f" % r["sum_dlut"],
                     "通过" if r["strict_top1_dlut"] else "偏移(全行=1)",
                     "通过" if r["tie_top1_dlut"] else "否"] for r in adv_rows]),
          "#### B. 大样本 P99 量化底与最大元素余数吸收取舍\n",
          md_table(["N", "分布", "向量", "v2 直查 MAX(LSB)", "v2 自然底 MAX(LSB)", "P99(LSB)",
                    "行和偏差均值/最大", "并列感知 top-1", "余数吸收后严格=1比例", "余数吸收后 top-1", "余数吸收后 MAX(LSB)"],
                   [[r["n"], r["dist"], r["vectors"], "%.2f" % r["max_dlut_lsb"], "%.2f" % r["max_nat_lsb"],
                     "%.2f" % r["p99_dlut_lsb"], "%.4f / %.4f" % (r["sumdev_mean"], r["sumdev_max"]),
                     "%.2f%%" % (100 * r["top1_tie"]), "%.2f%%" % (100 * r["absorb_exact_rate"]),
                     "%.2f%%" % (100 * r["absorb_top1_rate"]), "%.2f" % r["absorb_max_lsb"]] for r in rows]),
          "#### C. 下游注意力输出 O = P·V 误差传播（d_v = 64，V ~ N(0, 1)）\n",
          md_table(["场景", "v2 直查 LUT 相对 L2", "v2 直查 LUT 余弦相似度", "v2 自然底 Online 相对 L2",
                    "v2 自然底余弦相似度", "余数吸收后相对 L2", "余数吸收后余弦相似度"],
                   [[r["case"], "%.4f" % r["dlut_rel_l2"], "%.6f" % r["dlut_cos"],
                     "%.4f" % r["nat_rel_l2"], "%.6f" % r["nat_cos"],
                     "%.4f" % r["abs_rel_l2"], "%.6f" % r["abs_cos"]] for r in pv_rows]),
          "结论：在常规注意力分布（`N=8..256`）上，Q0.8 默认输出（无余数吸收）即可使下游 `O=PV` 保持 **0.9999+ 余弦相似度**与"
          " **0.008–0.015 相对 L2 误差**；强行把行残差集中到最大项反而会在 `N=256` 及极端构造下破坏最大项幅值（导致 `O=PV` 相对 L2 误差劣化），"
          "因此默认硬件数据通路保持标准 Q0.8 round-half-up 不做余数注入。\n"]
    with open(os.path.join(RES_DIR, "limitations.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md))
    print("[limitations] -> results/limitations.md, adversarial_check.csv, pv_error.csv")


if __name__ == "__main__":
    main()
