#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
题 13（大模型典型算子加速）Softmax 定点 golden model
====================================================
用途：
  1) 作为 RTL 的“整数运算参照”：本文件里每一个整数乘/加/移位，都对应 RTL 里的一条运算；
     RTL 仿真输出应与本模型 bit-exact。
  2) 作为“算法误差参照”：与 FP32 softmax 对比，给出 MAX / P99 / 平均误差，用于位宽与分段数选型。
  3) 提供两条 exp 近似路线的对照：PLA（分段线性，Electronics 2025 / TEA-S 路线）
     与 i-exp（I-BERT 的二阶多项式 + ln2 范围缩减）。

定点格式约定（与资料包第 5 节微架构一致）：
  输入   q_in : INT8，真实值 x = q_in / 8          （S_in = 1/8，范围 ±16）
  内部   q_x  : Q8.8   = round(x * 256)
  exp    q_e  : Q0.16  = round(exp(x) * 65536)
  累加   acc  : 32-bit 整数（= sum(q_e)，最大 N*65536）
  倒数   r    : Q0.24，LOD 种子 + Newton-Raphson 迭代
  输出   q_out: Q0.8   = round(softmax(x) * 256)，INT8 无符号 0..255

运行：
  python golden_model.py --sweep                 # 分段数 h 扫描 + i-exp 对照
  python golden_model.py --n 128 --trials 2000   # 随机 + 边界用例
  python golden_model.py --mode iexp --n 256
"""
import argparse
import math

import numpy as np

LN2 = math.log(2.0)
F_X = 8     # 内部 x 的小数位
F_E = 16    # exp 结果小数位
F_R = 24    # 倒数小数位
F_O = 8     # 输出小数位
S_IN = 8.0  # 输入 INT8 -> 真实值 的除数


# ---------------------------------------------------------------- FP32 参考
def softmax_fp32(x):
    x = np.asarray(x, dtype=np.float64)
    e = np.exp(x - x.max())
    return e / e.sum()


# ---------------------------------------------------------------- PLA 系数
def pla_coeffs(h, lo=-16.0, hi=0.0):
    """端点线性插值：e^x ≈ w*(x-x0) + e^{x0}。
    返回整数系数：w_q=Q0.16（斜率）, b_q=Q0.16（t 域截距=e^{x0}）, lo_q/h_q=Q8.8。"""
    n = int(round((hi - lo) / h))
    xs = lo + h * np.arange(n + 1)
    ys = np.exp(xs)
    w = (ys[1:] - ys[:-1]) / h
    w_q = np.round(w * (1 << F_E)).astype(np.int64)
    b_q = np.round(ys[:-1] * (1 << F_E)).astype(np.int64)
    lo_q = int(round(lo * (1 << F_X)))
    h_q = int(round(h * (1 << F_X)))
    return w_q, b_q, lo_q, h_q


def exp_pla_int(q_x, w_q, b_q, lo_q, h_q):
    """整数 PLA：idx 选择 + 一次乘 + 一次加（对应 RTL：ROM 读 + MAC）。"""
    idx = np.clip((q_x - lo_q) // h_q, 0, len(w_q) - 1)
    t = q_x - (lo_q + idx * h_q)                 # Q8.8, [0, h_q)
    prod = w_q[idx] * t                          # Q0.16 * Q8.8 = Q24
    e_q = ((prod + (1 << (F_X - 1))) >> F_X) + b_q[idx]   #  rounding -> Q0.16
    return np.clip(e_q, 0, 1 << F_E)


# ---------------------------------------------------------------- i-exp (I-BERT)
A_Q = int(round(0.3585 * (1 << F_X)))     # 92
B_Q = int(round(1.353 * (1 << F_X)))      # 346
C_Q = int(round(0.344 * (1 << F_E)))      # 22544
LN2_Q = int(round(LN2 * (1 << F_X)))      # 177


def exp_iexp_int(q_x):
    """I-BERT i-exp：x = -z*ln2 + p, p∈(-ln2,0]；L(p)=0.3585(p+1.353)^2+0.344；
    exp = L(p) >> z。全整数：两次乘 + 移位。"""
    q_x = np.minimum(q_x, 0)                      # safe softmax 后 x<=0
    z = (-q_x) // LN2_Q
    p_q = q_x + z * LN2_Q                         # Q8.8, (-177, 0]
    u_q = p_q + B_Q                               # Q8.8
    sq = u_q * u_q                                # Q16.16
    l_q = ((A_Q * sq + (1 << (F_X - 1))) >> F_X) + C_Q   # Q0.16
    e_q = l_q >> z
    return np.clip(e_q, 0, 1 << F_E)


# ---------------------------------------------------------------- 倒数 (LOD + NR)
def recip_int(acc, iters=4):
    """acc 为 Q0.16 的和（真实 s=acc/65536 ∈ [1,N]）。
    种子 r0 = 2^-ceil(log2 s)（LOD/优先编码器），NR: r <- r*(2 - s*r)。
    ceil(log2 s) = (acc-1).bit_length() - 16，保证 s*r0 ∈ (0.5, 1]，|e0|<=0.5。"""
    acc = np.maximum(acc, 1)
    s_q = acc                                     # Q0.16
    k = np.array([max(0, (int(v) - 1).bit_length() - F_E) for v in acc])
    r = (1 << F_R) >> k                           # Q0.24
    two = 2 << F_R
    for _ in range(iters):
        sr = (s_q * r) >> F_E                     # Q0.24
        r = (r * (two - sr)) >> F_R               # Q0.24
    return r


# ---------------------------------------------------------------- 完整定点 softmax
def softmax_fixed(q_in, mode="pla", h=0.25, iters=3, coeffs=None):
    q_in = np.asarray(q_in, dtype=np.int64)
    q_x = np.round(q_in * (1 << F_X) / S_IN).astype(np.int64)   # INT8 -> Q8.8
    q_x = q_x - q_x.max()                                       # safe softmax
    if mode == "pla":
        if coeffs is None:
            coeffs = pla_coeffs(h)
        w_q, b_q, lo_q, h_q = coeffs
        e_q = exp_pla_int(q_x, w_q, b_q, lo_q, h_q)
    else:
        e_q = exp_iexp_int(q_x)
    acc = int(e_q.sum())
    r = recip_int(np.array([acc]), iters=iters)[0]
    out = (e_q * r + (1 << (F_E + F_R - F_O - 1))) >> (F_E + F_R - F_O)
    return np.clip(out, 0, (1 << F_O) - 1).astype(np.int64)


# ---------------------------------------------------------------- 误差指标
def metrics(ref, out_q):
    got = out_q.astype(np.float64) / (1 << F_O)
    err = np.abs(got - ref)
    rel = err / np.maximum(ref, 1e-3)
    return {
        "max_abs": float(err.max()),
        "p99_abs": float(np.quantile(err, 0.99)),
        "mean_abs": float(err.mean()),
        "max_rel": float(rel.max()),
        "sum_dev": float(abs(got.sum() - 1.0)),
        "top1_ok": bool(int(np.argmax(got)) == int(np.argmax(ref))),
    }


def agg(rows):
    keys = ["max_abs", "p99_abs", "mean_abs", "max_rel", "sum_dev"]
    out = {k: float(np.mean([r[k] for r in rows])) for k in keys}
    out["max_abs_worst"] = float(max(r["max_abs"] for r in rows))
    out["top1_rate"] = float(np.mean([r["top1_ok"] for r in rows]))
    return out


# ---------------------------------------------------------------- 用例
def boundary_vectors(n):
    vs = []
    vs.append(("all_equal", np.zeros(n, dtype=np.int64)))
    v = np.full(n, -128, dtype=np.int64); v[0] = 127
    vs.append(("one_dominant", v))
    vs.append(("all_min", np.full(n, -128, dtype=np.int64)))
    vs.append(("alternating", np.where(np.arange(n) % 2 == 0, 127, -128).astype(np.int64)))
    vs.append(("ramp", np.linspace(-128, 127, n).astype(np.int64)))
    v = np.full(n, -128, dtype=np.int64); v[:: max(1, n // 8)] = 100
    vs.append(("sparse_peak", v))
    return vs


def run(n, trials, mode, h, iters, seed, dist):
    rng = np.random.default_rng(seed)
    coeffs = pla_coeffs(h) if mode == "pla" else None
    rows = []
    for name, v in boundary_vectors(n):
        ref = softmax_fp32(v / S_IN)
        rows.append(metrics(ref, softmax_fixed(v, mode, h, iters, coeffs)))
    for _ in range(trials):
        if dist == "attn":
            x = rng.normal(0.0, 4.0, n)
            v = np.clip(np.round(x * S_IN), -128, 127).astype(np.int64)
        else:
            v = rng.integers(-128, 128, n).astype(np.int64)
        ref = softmax_fp32(v / S_IN)
        rows.append(metrics(ref, softmax_fixed(v, mode, h, iters, coeffs)))
    return agg(rows)


def main():
    ap = argparse.ArgumentParser(description="题13 Softmax 定点 golden model")
    ap.add_argument("--n", type=int, default=128)
    ap.add_argument("--trials", type=int, default=1000)
    ap.add_argument("--mode", choices=["pla", "iexp"], default="pla")
    ap.add_argument("--h", type=float, default=0.25)
    ap.add_argument("--iters", type=int, default=4)
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--dist", choices=["uniform", "attn"], default="uniform")
    ap.add_argument("--sweep", action="store_true", help="扫描 PLA 分段数 h 并对照 i-exp")
    a = ap.parse_args()

    if a.sweep:
        print("n=%d trials=%d dist=%s iters=%d" % (a.n, a.trials, a.dist, a.iters))
        print("%-10s %10s %10s %10s %10s %9s" %
              ("mode/h", "max_abs", "p99_abs", "mean_abs", "max_rel", "top1"))
        for h in (1.0, 0.5, 0.25, 0.125):
            r = run(a.n, a.trials, "pla", h, a.iters, a.seed, a.dist)
            print("pla h=%-5.3f %10.5f %10.5f %10.5f %10.4f %8.1f%%" %
                  (h, r["max_abs_worst"], r["p99_abs"], r["mean_abs"], r["max_rel"], 100 * r["top1_rate"]))
        r = run(a.n, a.trials, "iexp", 0.25, a.iters, a.seed, a.dist)
        print("%-10s %10.5f %10.5f %10.5f %10.4f %8.1f%%" %
              ("i-exp", r["max_abs_worst"], r["p99_abs"], r["mean_abs"], r["max_rel"], 100 * r["top1_rate"]))
        return

    r = run(a.n, a.trials, a.mode, a.h, a.iters, a.seed, a.dist)
    print("mode=%s h=%s n=%d trials=%d iters=%d" % (a.mode, a.h, a.n, a.trials, a.iters))
    for k in ("max_abs_worst", "p99_abs", "mean_abs", "max_rel", "sum_dev", "top1_rate"):
        print("  %-14s %.6f" % (k, r[k]))


if __name__ == "__main__":
    main()
