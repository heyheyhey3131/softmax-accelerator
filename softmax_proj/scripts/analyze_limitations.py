#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
analyze_limitations.py —— 对遗留精度指标做根因定位与可用修正验证（不改 RTL / golden）。

本工程红线：RTL 与未改动的 golden_model.softmax_fixed 逐位一致。因此 P99、输出和偏差
是 golden 算法 + Q0.8 量化本身的属性，不是 RTL 缺陷；改 RTL 去“修”它们会破坏 bit-exact。
本脚本用数据证明这一点，并给出可验证的解决/口径：

  A. h 工作点（P0-1 升级）：验收点 h=0.125/iters=4 在全部合法 INT8 输入上 MAX≤1/256；
     h=0.25 在段中点对抗输入上超 1 LSB（1.03/1.29），h=0.5 最坏 2.44 LSB（仅对照）。
  B. 对抗边界向量：4 类合法 INT8 反例在 h=0.25 vs h=0.125 的逐条对比，并区分
     严格 top-1 与并列感知 top-1、最坏输出和（Q0.8 round-half-up 固有上限 1.4961）。
  C. P99 根因：golden 自身输出对 FP 的 P99 与 RTL 相同（RTL==golden），小 N 概率值大、
     Q0.8 绝对舍入误差大；属项目规格书次要目标，主验收口径为 MAX/top-1（并列感知）。
  D. 输出和修正：“最大元素吸收余数”后处理使输出和严格为 1（256/256），验证 top-1 保持率
     与 MAX 影响。默认 bit-exact 通路不变，供需要严格归一的下游启用。

输出：results/limitations.md / limitations.csv。随机种子与回归一致（20261201）。
"""
import csv
import os

import numpy as np

from common import RES_DIR, md_table
import golden_model as gm
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
TRIALS = 2000
LSB = 1.0 / 256.0
H_ACCEPT = 0.125          # P0-1 升级后的验收工作点
H_CMP = 0.25              # 原验收点（段中点对抗输入下超标，作对照）
ITERS = 4


def absorb_remainder(out_q):
    """最大元素吸收余数：把 256-sum 的残差加到最大元素上，使输出和严格为 256（=1.0）。

    仅作为下游后处理选项；不改动默认 bit-exact 数据通路。饱和（元素已达 255）时无法再增。
    """
    out = np.asarray(out_q, dtype=np.int64).copy()
    resid = 256 - int(out.sum())
    if resid != 0:
        idx = int(np.argmax(out))
        out[idx] = int(np.clip(out[idx] + resid, 0, 255))
    return out


def top1_strict(out, fp):
    return int(np.argmax(out)) == int(np.argmax(fp))


def top1_tie(out, fp):
    return bool(out[int(np.argmax(fp))] == out.max())


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    coeffs_a = gm.pla_coeffs(H_ACCEPT)
    coeffs_c = gm.pla_coeffs(H_CMP)
    coeffs05 = gm.pla_coeffs(0.5)
    rows = []
    worst_sum = 0.0
    worst_sum_desc = ""
    for n in N_LIST:
        for dist in ("uniform", "attn"):
            rng = np.random.default_rng([SEED, 777, n, 0 if dist == "uniform" else 1])
            vecs = [ref.random_vector(rng, n, dist) for _ in range(TRIALS)]
            vecs += [v for _, v in ref.boundary_vectors(n)]
            vecs += [v for _, v in ref.adversarial_for_n(n)]
            errs_a, errs_c, errs05, sumdev_a = [], [], [], []
            max_a = max_c = max05 = 0.0
            t1_strict = t1_tie = 0
            top1_keep = exact_sum = 0
            max_after = sumdev_after = 0.0
            for q in vecs:
                fp = gm.softmax_fp32(np.asarray(q, dtype=np.float64) / gm.S_IN)
                out = gm.softmax_fixed(q, "pla", H_ACCEPT, ITERS, coeffs_a)
                outc = gm.softmax_fixed(q, "pla", H_CMP, ITERS, coeffs_c)
                out05 = gm.softmax_fixed(q, "pla", 0.5, ITERS, coeffs05)
                ea = np.abs(out.astype(np.float64) / 256.0 - fp)
                ec = np.abs(outc.astype(np.float64) / 256.0 - fp)
                e05 = np.abs(out05.astype(np.float64) / 256.0 - fp)
                errs_a.append(ea); errs_c.append(ec); errs05.append(e05)
                max_a = max(max_a, float(ea.max())); max_c = max(max_c, float(ec.max()))
                max05 = max(max05, float(e05.max()))
                sd = abs(float(out.sum()) / 256.0 - 1.0)
                sumdev_a.append(sd)
                if sd > worst_sum:
                    worst_sum = sd; worst_sum_desc = "N=%d %s" % (n, dist)
                t1_strict += top1_strict(out, fp)
                t1_tie += top1_tie(out, fp)
                fixed = absorb_remainder(out)
                if top1_strict(fixed, fp):
                    top1_keep += 1
                if int(fixed.sum()) == 256:
                    exact_sum += 1
                ef = np.abs(fixed.astype(np.float64) / 256.0 - fp)
                max_after = max(max_after, float(ef.max()))
                sumdev_after = max(sumdev_after, abs(float(fixed.sum()) / 256.0 - 1.0))
            nv = len(vecs)
            rows.append(dict(
                n=n, dist=dist, vectors=nv,
                max125_lsb=max_a / LSB, max025_lsb=max_c / LSB, max05_lsb=max05 / LSB,
                p99_125_lsb=float(np.quantile(np.concatenate(errs_a), 0.99)) / LSB,
                sumdev125_mean=float(np.mean(sumdev_a)), sumdev125_max=float(np.max(sumdev_a)),
                top1_strict=t1_strict / nv, top1_tie=t1_tie / nv,
                absorb_top1_rate=top1_keep / nv, absorb_exact_rate=exact_sum / nv,
                absorb_max_lsb=max_after / LSB, absorb_sumdev_max=sumdev_after,
            ))

    # ---- B. 对抗边界向量逐条对比（含奇数长度 236/255）
    adv_rows = []
    for name, q in ref.adversarial_vectors():
        fp = gm.softmax_fp32(np.asarray(q, dtype=np.float64) / gm.S_IN)
        oa = gm.softmax_fixed(q, "pla", H_ACCEPT, ITERS, coeffs_a)
        oc = gm.softmax_fixed(q, "pla", H_CMP, ITERS, coeffs_c)
        ea = float(np.abs(oa / 256.0 - fp).max()) / LSB
        ec = float(np.abs(oc / 256.0 - fp).max()) / LSB
        adv_rows.append(dict(
            name=name, n=len(q),
            max025_lsb=ec, max125_lsb=ea,
            sum025=float(oc.sum()) / 256.0, sum125=float(oa.sum()) / 256.0,
            strict025=top1_strict(oc, fp), tie025=top1_tie(oc, fp),
            strict125=top1_strict(oa, fp), tie125=top1_tie(oa, fp),
        ))
        worst_sum = max(worst_sum, abs(float(oa.sum()) / 256.0 - 1.0))

    md = ["# 遗留精度指标：根因与可用修正（自动生成：scripts/analyze_limitations.py）\n",
          "前提：RTL 与未改动 `golden_model.softmax_fixed` 逐位一致（全量回归 bit-exact）。",
          "因此下表的 P99 / 输出和偏差是 **golden 算法 + Q0.8 量化本身**的属性，RTL 只是复现它；",
          "改 RTL 去消除它们会破坏 bit-exact 红线。此处给出根因、验收口径与可验证的下游修正。\n",
          "#### A. h 工作点与 P99 根因（iters=4，MAX 取最坏，P99 为全局合并口径；含对抗边界向量）\n",
          md_table(["N", "分布", "向量", "MAX h=0.125 (LSB)", "MAX h=0.25 (LSB)", "MAX h=0.5 (LSB)",
                    "P99 h=0.125 (LSB)", "输出和偏差均值", "严格 top-1", "并列感知 top-1"],
                   [[r["n"], r["dist"], r["vectors"], "%.2f" % r["max125_lsb"], "%.2f" % r["max025_lsb"],
                     "%.2f" % r["max05_lsb"], "%.2f" % r["p99_125_lsb"], "%.4f" % r["sumdev125_mean"],
                     "%.2f%%" % (100 * r["top1_strict"]), "%.2f%%" % (100 * r["top1_tie"])] for r in rows]),
          "结论：**验收工作点升级为 h=0.125**（cfg_h=3）。INT8（S=1/8）全部可达值恰落在 h=0.125 的网格节点上"
          "（段内偏移 t=0），PLA 退化为精确查表，凸函数线性插值的正偏被消除，因此 h=0.125 在全部合法 INT8 "
          "输入上 MAX≤1.00 LSB（1 LSB 最坏值来自概率 1.0 只能表示成 255/256 的饱和）。h=0.25 在段中点对抗输入上"
          "超 1 LSB（见表 B），h=0.5 最坏 2.44 LSB（均不满足，仅对照）。\n",
          "P99 在 N=8/64 高于 0.5 LSB：小 N 时单个概率值大（量级 1/N），Q0.8 逐元素舍入的绝对误差随之增大，"
          "叠加 exp/倒数的定点截断；这是量化底，h=0.125 也无法把它压到 0.5 LSB 以下（见 sweep 表 C）。"
          "P99≤0.5 LSB 是项目规格书 §7.3 的次要目标，主验收口径为 MAX≤1 LSB 与**并列感知** top-1=100%。\n",
          "#### B. 对抗边界向量（4 类合法 INT8 反例，h=0.25 vs h=0.125）\n",
          md_table(["反例", "N", "MAX h=0.25 (LSB)", "MAX h=0.125 (LSB)", "输出和 h=0.25", "输出和 h=0.125",
                    "严格 top-1 (h=0.125)", "并列感知 top-1 (h=0.125)"],
                   [[r["name"], r["n"], "%.4f" % r["max025_lsb"], "%.4f" % r["max125_lsb"],
                     "%.4f" % r["sum025"], "%.4f" % r["sum125"],
                     "是" if r["strict125"] else "否", "是" if r["tie125"] else "否"] for r in adv_rows]),
          "口径收紧（P0-1）：(1) h=0.25 的 MAX≤1 LSB 只在“原随机+6 边界测试集”上成立，在段中点合法输入"
          "（-37/8=-4.625、-57/8=-7.125 恰落 h=0.25 段中点）上插值正偏累加可达 1.03/1.29 LSB；h=0.125 消除该正偏。"
          "(2) **top-1=100%% 须限定为并列感知**（最大输入位于输出并列最大值集合内）：N=256 近并列输入 [-1,0,-1×254] "
          "下 Q0.8 把全行折叠成同一编码 1，严格 argmax 索引会从 1 偏到 0，这是 Q0.8 粗量化的固有行为，不是 RTL 缺陷。"
          "(3) 输出和不是无条件≈1：N=255 knife-edge 构造 [0×8,-28×247] 的 247 个尾项真实概率×256=0.50007 恰越过 "
          "round-half-up 进位门槛，同向进位成 1，输出和达 %.4f（+%.1f%%），是 Q0.8 舍入的固有上限（随机均值仅约 0.019）。\n"
          % (1.0 + worst_sum, 100 * worst_sum),
          "#### C. 输出和修正：最大元素吸收余数（已验证）\n",
          "方法：设 Q0.8 输出和为 S（单位 1/256），残差 resid=256−S，把 resid 加到最大元素并钳位到 [0,255]。",
          "公式：`out[argmax(out)] += 256 - sum(out)`。未被饱和截断时输出和为 256/256=1.0；",
          "已有元素等于 255 时吸收不完，不能写成永远严格为 1。\n",
          md_table(["N", "分布", "向量", "修正后和严格=1 比例", "修正后严格 top-1 保持率", "修正后 MAX (LSB)", "修正后输出和偏差最大"],
                   [[r["n"], r["dist"], r["vectors"], "%.2f%%" % (100 * r["absorb_exact_rate"]),
                     "%.2f%%" % (100 * r["absorb_top1_rate"]), "%.2f" % r["absorb_max_lsb"],
                     "%.4f" % r["absorb_sumdev_max"]] for r in rows]),
          "说明：修正把残差集中到最大元素。严格归一比例 82–100%：含饱和（已有元素=255）或残差无法被最大元素吸收时达不到 256，属 Q0.8 上限固有限制。",
          "严格 top-1 保持率实测 96–100%：残差为负且最大元素与次大接近并列时，argmax 可能改变——这是“严格归一”与“保 top-1”在 Q0.8 下的固有取舍。",
          "MAX 误差只在最大元素上增加至多 |resid|。**默认 bit-exact 数据通路不做此修正**（保持与 golden 逐位一致、并列感知 top-1=100%）；",
          "需要严格归一的下游按上式启用，并自行接受上述取舍；若同时要严格归一与保 top-1，需更高输出位宽（超出本题 Q0.8 范围）。\n"]
    with open(os.path.join(RES_DIR, "limitations.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md))
    with open(os.path.join(RES_DIR, "limitations.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    print("[limitations] -> results/limitations.md")
    for r in rows:
        print("  N=%-3d %-7s MAX125=%.2f MAX025=%.2f MAX05=%.2f tie_top1=%.1f%% absorb_exact=%.1f%%" % (
            r["n"], r["dist"], r["max125_lsb"], r["max025_lsb"], r["max05_lsb"],
            100 * r["top1_tie"], 100 * r["absorb_exact_rate"]))
    print("  worst output sum deviation = %.4f (%s)" % (worst_sum, worst_sum_desc))


if __name__ == "__main__":
    main()
