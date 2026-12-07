#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
top1_eval.py —— 严格 top-1 保持方案的定点模型级评估（不跑仿真器；RTL 证据在 run_regression.py 的 top1_* 组）。

比较三种“最后一步取整”在同一批 (e_q, r) 上的结果：
  base : round-half-up（原 golden_model / golden_v2 的输出，EN_TOP1=0）
  A    : 首个最大值向上取整、其余向下取整（评审建议的示例方案，未进入 RTL）
  B    : round-half-up + 并列裁决（model/golden_top1.py，EN_TOP1=1 的 RTL 与之逐位一致）
指标：严格 top-1（首索引 argmax 相同）、并列感知 top-1、MAX / P99 / mean（LSB）、sum_dev、被改动的行与元素数。
样本：N ∈ {8, 64, 128, 256} × {uniform, attn, neartie} 各 2000 条随机向量（uniform/attn 另加 6 条边界向量），
另有 golden_top1 / golden_v2 的全部定向对抗行，以及裁决阈值 T = 2^-T_LOG2 的扫描。
方案 B 任一行严格 top-1 未命中、任一验收配置 MAX > 1 LSB、或被改动元素的舍入前误差 >= T，脚本以非零码退出。
输出：results/top1_eval.md / top1_eval.csv / top1_eval.json / top1_adversarial.csv
"""
import csv
import json
import os
import sys

import numpy as np

from common import RES_DIR, md_table
import golden_model as gm
import golden_top1 as gt1
import golden_v2 as g2
import softmax_ref as ref

SEED = 20261201
N_LIST = [8, 64, 128, 256]
DISTS = ["uniform", "attn", "neartie"]
TRIALS = 2000
# (label, route, hcode, iters, use_seed_lut)
CONFIGS = [("基线 PLA h=0.125 + LOD 4NR", "pla", 3, 4, False),
           ("v2 直查 LUT + 种子表 2NR", "dlut", 3, 2, True),
           ("v2 直查 LUT + 种子表 1NR", "dlut", 3, 1, True),
           ("v2 自然底 online + 种子表 2NR", "nat", 3, 2, True),
           ("v2 自然底 online + 种子表 1NR", "nat", 3, 1, True)]
SCHEMES = [("base", "round-half-up（EN_TOP1=0）"), ("A", "方案 A：首最大 ceil / 其余 floor"),
           ("B", "方案 B：并列裁决（EN_TOP1=1）")]


def route_eq(v, route):
    """(e_q, acc) of one row for a route; the reciprocal is applied separately per NR setting."""
    if route == "pla":
        t = ref.softmax_trace(v, ref.MODE_PLA, 3, 4, check=False)
    elif route == "dlut":
        t = g2.direct_lut_trace(v, 2, True)
    else:
        t = g2.online_nat_trace(v, 2, True)
    return np.asarray(t["e_q"], dtype=np.int64), int(t["acc"])


def recip(acc, iters, use_seed_lut):
    return g2.recip_seed_scalar(acc, iters) if use_seed_lut else int(gm.recip_int(np.array([acc]), iters=iters)[0])


def make_vectors(n, dist):
    rng = np.random.default_rng([SEED, 4711, n, DISTS.index(dist)])
    if dist == "neartie":
        return [gt1.near_tie_vector(rng, n, 1 + t % 3) for t in range(TRIALS)]
    return [ref.random_vector(rng, n, dist) for _ in range(TRIALS)] + [v for _, v in ref.boundary_vectors(n)]


class Acc:
    """Running metrics of one (config, N, distribution, scheme)."""

    def __init__(self):
        self.rows = self.strict = self.tie = self.ch_rows = self.ch_elems = 0
        self.errs, self.sd = [], []
        self.ch_max = 0.0

    def add(self, out, base, fp, m):
        e = np.abs(out - fp)
        self.rows += 1
        self.strict += int(int(np.argmax(out)) == m)
        self.tie += int(out[m] == out.max())
        self.errs.append(e)
        self.sd.append(abs(float(out.sum()) / 256.0 - 1.0))
        ch = out != base
        if ch.any():
            self.ch_rows += 1
            self.ch_elems += int(ch.sum())
            self.ch_max = max(self.ch_max, float(e[ch].max()))

    def row(self):
        e = np.concatenate(self.errs)
        return dict(vectors=self.rows, strict_top1=self.strict / self.rows, tie_top1=self.tie / self.rows,
                    max_lsb=float(e.max()), p99_lsb=float(np.quantile(e, 0.99)), mean_lsb=float(e.mean()),
                    sum_dev_mean=float(np.mean(self.sd)), sum_dev_max=float(np.max(self.sd)),
                    changed_rows=self.ch_rows, changed_elems=self.ch_elems, changed_max_lsb=self.ch_max)


def outputs(e_q, r, m, t_log2=gt1.T_LOG2):
    base = np.minimum(gt1.products(e_q, r) >> 32, 255)
    return dict(base=base, A=gt1.ceil_floor(e_q, r, m), B=gt1.top1_fix(e_q, r, m, t_log2)[0])


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    ok = True
    rows = []
    pre_max = 0.0                   # pre-rounding error of the elements touched by scheme B
    for n in N_LIST:
        for dist in DISTS:
            acc = {(c[0], s): Acc() for c in CONFIGS for s, _ in SCHEMES}
            for v in make_vectors(n, dist):
                m = gt1.first_max_index(v)
                fp = gm.softmax_fp32(v.astype(np.float64) / gm.S_IN) * 256.0
                cache = {}
                for label, route, hc, it, seed in CONFIGS:
                    if route not in cache:
                        cache[route] = route_eq(v, route)
                    e_q, a = cache[route]
                    r = recip(a, it, seed)
                    o = outputs(e_q, r, m)
                    for s, _ in SCHEMES:
                        acc[(label, s)].add(o[s], o["base"], fp, m)
                    ch = o["B"] != o["base"]
                    if ch.any():
                        pre = np.abs(e_q * r / 4294967296.0 - fp)
                        pre_max = max(pre_max, float(pre[ch].max()), float(pre[m]))
            for label, route, hc, it, seed in CONFIGS:
                for s, sname in SCHEMES:
                    d = acc[(label, s)].row()
                    d.update(config=label, n=n, dist=dist, scheme=s)
                    rows.append(d)
            print("[top1_eval] N=%d %s done" % (n, dist), flush=True)
    keys = ["config", "n", "dist", "scheme", "vectors", "strict_top1", "tie_top1", "max_lsb", "p99_lsb", "mean_lsb",
            "sum_dev_mean", "sum_dev_max", "changed_rows", "changed_elems", "changed_max_lsb"]
    with open(os.path.join(RES_DIR, "top1_eval.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=keys)
        wr.writeheader()
        wr.writerows(rows)

    # ------------------------------------------------------------ directed adversarial rows
    adv = []
    for name, v in gt1.top1_adversarial_vectors() + g2.adversarial_vectors():
        m = gt1.first_max_index(v)
        fp = gm.softmax_fp32(v.astype(np.float64) / gm.S_IN) * 256.0
        for label, route, hc, it, seed in (CONFIGS[1], CONFIGS[3]):
            e_q, a = route_eq(v, route)
            r = recip(a, it, seed)
            o = outputs(e_q, r, m)
            _, info = gt1.top1_fix(e_q, r, m)
            d = dict(name=name, n=len(v), config=label, m_idx=m, base_argmax=int(np.argmax(o["base"])),
                     k=info["k"], mode="U" if info["u_mode"] else "L", n_fix=info["n_fix"])
            for s in ("base", "A", "B"):
                d["strict_" + s] = int(int(np.argmax(o[s])) == m)
                d["max_lsb_" + s] = float(np.abs(o[s] - fp).max())
                d["sum_" + s] = float(o[s].sum()) / 256.0
            adv.append(d)
            ch = o["B"] != o["base"]
            if ch.any():
                pre = np.abs(e_q * r / 4294967296.0 - fp)
                pre_max = max(pre_max, float(pre[ch].max()), float(pre[m]))
    with open(os.path.join(RES_DIR, "top1_adversarial.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(adv[0].keys()))
        wr.writeheader()
        wr.writerows(adv)

    # ------------------------------------------------------------ threshold sweep (Direct LUT + 2NR)
    sweep_vecs = [v for _, v in gt1.top1_adversarial_vectors()]
    for n in (64, 128, 256):
        sweep_vecs += make_vectors(n, "neartie")
    cached = []
    for v in sweep_vecs:
        e_q, a = route_eq(v, "dlut")
        cached.append((v, e_q, recip(a, 2, True), gt1.first_max_index(v),
                       gm.softmax_fp32(v.astype(np.float64) / gm.S_IN) * 256.0))
    t_rows = []
    for t_log2 in (3, 4, 5, 6, 7, 8):
        a = Acc()
        lowered_rows = 0
        for v, e_q, r, m, fp in cached:
            o = outputs(e_q, r, m, t_log2)
            a.add(o["B"], o["base"], fp, m)
            lowered_rows += int(int((o["B"] != o["base"]).sum()) > 1)
        d = a.row()
        d.update(t_log2=t_log2, lowered_rows=lowered_rows)
        t_rows.append(d)

    # ------------------------------------------------------------ checks
    b_rows = [r for r in rows if r["scheme"] == "B"]
    if any(r["strict_top1"] != 1.0 for r in b_rows) or any(d["strict_B"] != 1 for d in adv):
        print("[top1_eval] FAIL: scheme B missed a strict top-1")
        ok = False
    if any(r["max_lsb"] > 1.0 for r in b_rows) or any(d["max_lsb_B"] > 1.0 for d in adv):
        print("[top1_eval] FAIL: scheme B exceeds 1 LSB")
        ok = False
    if pre_max >= 2.0 ** -gt1.T_LOG2:
        print("[top1_eval] FAIL: pre-rounding error %.5f LSB of a tie-broken element reaches the raise threshold" % pre_max)
        ok = False

    # ------------------------------------------------------------ markdown
    def worst(cfg, s, key, fn=max, dists=DISTS):
        return fn(r[key] for r in rows if r["config"] == cfg and r["scheme"] == s and r["dist"] in dists)

    def total(cfg, s, key, dists=DISTS):
        return sum(r[key] for r in rows if r["config"] == cfg and r["scheme"] == s and r["dist"] in dists)

    n_rows_cfg = sum(r["vectors"] for r in rows if r["config"] == CONFIGS[0][0] and r["scheme"] == "base")
    md = ["# 严格 top-1 保持方案评估（自动生成：scripts/top1_eval.py）\n",
          "#### A. 三种取整方案在同一批 (e_q, r) 上的对比（定点模型级）\n",
          "每个配置共 %d 行：N∈{8,64,128,256} × {uniform, attn（各 2000 条随机 + 6 条边界）, neartie（2000 条随机近并列行）}；"
          "表中为这些 (N, 分布) 组合上的最坏值，逐组合明细见 results/top1_eval.csv。"
          "“改动行/元素”指相对 round-half-up 输出发生变化的行数与元素数。\n" % n_rows_cfg]
    tab = []
    for label, route, hc, it, seed in CONFIGS:
        for s, sname in SCHEMES:
            tab.append([label, sname, "%.2f%%" % (100 * worst(label, s, "strict_top1", min)),
                        "%.2f%%" % (100 * worst(label, s, "tie_top1", min)),
                        "%.4f" % worst(label, s, "max_lsb"), "%.3f" % worst(label, s, "p99_lsb"),
                        "%.3f" % worst(label, s, "mean_lsb"), "%.4f" % worst(label, s, "sum_dev_mean"),
                        "%.4f" % worst(label, s, "sum_dev_max"),
                        "%d / %d" % (total(label, s, "changed_rows"), total(label, s, "changed_elems"))])
    md.append(md_table(["配置", "取整方案", "严格 top-1 最小", "并列感知 top-1 最小", "MAX (LSB)", "P99 最坏 (LSB)",
                        "mean 最坏 (LSB)", "sum_dev 均值最坏", "sum_dev 最大", "改动行 / 元素"], tab))
    md.append("只看常规分布（uniform + attn，每配置 %d 行），方案 B 与 round-half-up 的差别：\n" %
              sum(r["vectors"] for r in rows if r["config"] == CONFIGS[0][0] and r["scheme"] == "base"
                  and r["dist"] != "neartie"))
    reg = ("uniform", "attn")
    md.append(md_table(["配置", "base 严格 top-1 未命中行", "方案 B 改动行 / 元素", "方案 A 改动行 / 元素",
                        "方案 A MAX (LSB)", "方案 A P99 最坏 (LSB)", "方案 B MAX (LSB)", "方案 B P99 最坏 (LSB)"],
                       [[label,
                         int(round(sum(r["vectors"] * (1 - r["strict_top1"]) for r in rows
                                       if r["config"] == label and r["scheme"] == "base" and r["dist"] in reg))),
                         "%d / %d" % (total(label, "B", "changed_rows", reg), total(label, "B", "changed_elems", reg)),
                         "%d / %d" % (total(label, "A", "changed_rows", reg), total(label, "A", "changed_elems", reg)),
                         "%.4f" % worst(label, "A", "max_lsb", max, reg), "%.3f" % worst(label, "A", "p99_lsb", max, reg),
                         "%.4f" % worst(label, "B", "max_lsb", max, reg), "%.3f" % worst(label, "B", "p99_lsb", max, reg)]
                        for label, _, _, _, _ in CONFIGS]))
    a_over = sorted({(r["config"], r["n"], r["dist"], r["max_lsb"]) for r in rows
                     if r["scheme"] == "A" and r["max_lsb"] > 1.0}, key=lambda t: -t[3])
    md.append("方案 A 的问题：向下取整把硬件舍入前误差直接叠加到 1 LSB 之上，在 %d 个 (配置, N, 分布) 组合里 MAX 超过 1 LSB"
              "（最大 **%.4f LSB**：%s，N=%d，%s），并使行和系统性偏小（sum_dev 最大 %.4f）、P99 接近 1 LSB，因此不采用。"
              "方案 B 在常规分布上与 round-half-up 逐位相同，只在近并列行改动个别元素。\n"
              % (len(a_over), a_over[0][3] if a_over else 0.0, a_over[0][0] if a_over else "-",
                 a_over[0][1] if a_over else 0, a_over[0][2] if a_over else "-",
                 max(r["sum_dev_max"] for r in rows if r["scheme"] == "A")))

    md.append("#### B. 定向对抗行逐行结果（v2 直查 LUT + 2NR；自然底 online + 2NR 的结果在 results/top1_adversarial.csv）\n")
    md.append(md_table(["对抗行", "N", "首个最大值索引 m", "base 首索引 argmax", "base 严格", "方案 B 严格", "裁决模式 / 改动元素",
                        "MAX base → B (LSB)", "行和 base → B", "方案 A MAX (LSB) / 行和"],
                       [[d["name"], d["n"], d["m_idx"], d["base_argmax"], "是" if d["strict_base"] else "**否**",
                         "是" if d["strict_B"] else "**否**", "%s / %d" % (d["mode"], d["n_fix"]),
                         "%.4f → %.4f" % (d["max_lsb_base"], d["max_lsb_B"]),
                         "%.4f → %.4f" % (d["sum_base"], d["sum_B"]),
                         "%.4f / %.4f" % (d["max_lsb_A"], d["sum_A"])]
                        for d in adv if d["config"] == CONFIGS[1][0]]))
    n_adv = len([d for d in adv if d["config"] == CONFIGS[1][0]])
    v_ff = dict(gt1.top1_adversarial_vectors())["t1_n152_forced_floor"]
    fp_ff = gm.softmax_fp32(v_ff.astype(np.float64) / gm.S_IN) * 256.0
    d_ff = [d for d in adv if d["name"] == "t1_n152_forced_floor" and d["config"] == CONFIGS[1][0]][0]
    md.append("%d 条对抗行中 round-half-up 有 %d 条严格 top-1 未命中，方案 B 全部命中。"
              "`t1_n152_forced_floor` 一行说明严格 top-1 在 Q0.8 下的固有代价：FP 最大值 %.4f LSB（最后一个元素），"
              "它前面的 %d 个元素各 %.4f LSB；在 MAX ≤ 1 LSB 约束下最大项只能取 %d 或 %d，前面的元素必须严格更小且自身误差也"
              "不能超过 1 LSB，只能全部取 %d——这是同时满足两项约束的唯一输出，行和因此由 %.4f 变为 %.4f。\n"
              % (n_adv, sum(1 - d["strict_base"] for d in adv if d["config"] == CONFIGS[1][0]),
                 fp_ff[-1], len(v_ff) - 1, fp_ff[0], int(np.ceil(fp_ff[-1] - 1)), int(np.floor(fp_ff[-1] + 1)),
                 int(np.ceil(fp_ff[0] - 1)), d_ff["sum_base"], d_ff["sum_B"]))

    md.append("#### C. 裁决阈值 T 的取舍（v2 直查 LUT + 2NR；%d 条近并列/对抗行）\n" % len(cached))
    md.append("`T = 2^-T_LOG2`：最大项舍入余量 `v_m − k ≥ T` 时抬高最大项（只改 1 个元素，误差 ≤ 1 − T），"
              "否则压低并列的较小项。T 越小被压低的元素越少、行和越接近 1，但抬高后的误差越接近 1 LSB；"
              "T 必须大于舍入前误差（本批被改动元素实测 ≤ %.5f LSB）。RTL 取 `T_LOG2 = %d`。\n"
              % (pre_max, gt1.T_LOG2))
    md.append(md_table(["T_LOG2", "T (LSB)", "严格 top-1", "被改动元素 MAX (LSB)", "改动行 / 元素", "改动 >1 个元素的行",
                        "sum_dev 最大"],
                       [["%d%s" % (d["t_log2"], "（采用）" if d["t_log2"] == gt1.T_LOG2 else ""), "%.5f" % 2.0 ** -d["t_log2"],
                         "%.2f%%" % (100 * d["strict_top1"]), "%.4f" % d["changed_max_lsb"],
                         "%d / %d" % (d["changed_rows"], d["changed_elems"]), d["lowered_rows"],
                         "%.4f" % d["sum_dev_max"]] for d in t_rows]))
    with open(os.path.join(RES_DIR, "top1_eval.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    summary = dict(ok=ok, t_log2=gt1.T_LOG2, pre_max_lsb=pre_max,
                   strict_min_B=min(r["strict_top1"] for r in b_rows), max_lsb_B=max(r["max_lsb"] for r in b_rows),
                   max_lsb_A=max(r["max_lsb"] for r in rows if r["scheme"] == "A"),
                   regular_rows_per_config=sum(r["vectors"] for r in rows if r["config"] == CONFIGS[0][0]
                                               and r["scheme"] == "B" and r["dist"] in reg),
                   regular_changed_elems_B=sum(r["changed_elems"] for r in b_rows if r["dist"] in reg),
                   tie_broken_rows_B=sum(r["changed_rows"] for r in b_rows),
                   adversarial_rows=n_adv, adversarial_base_misses=sum(1 - d["strict_base"] for d in adv
                                                                       if d["config"] == CONFIGS[1][0]))
    with open(os.path.join(RES_DIR, "top1_eval.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
    print("[top1_eval] scheme B: strict top-1 min %.2f%%, MAX %.4f LSB, tie-broken rows %d; scheme A MAX %.4f LSB; "
          "pre-rounding error of touched elements <= %.5f LSB -> results/top1_eval.md (%s)" %
          (100 * min(r["strict_top1"] for r in b_rows), max(r["max_lsb"] for r in b_rows),
           sum(r["changed_rows"] for r in b_rows), max(r["max_lsb"] for r in rows if r["scheme"] == "A"),
           pre_max, "OK" if ok else "FAIL"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
