#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
golden_top1.py —— 严格 top-1 保持扩展（综合参数 EN_TOP1=1）的定点参考模型。

不修改 model/golden_model.py / golden_v2.py / golden_ext.py：本模型只在各路线已有的
(e_q, r) 之上重新定义“最后一步取整”，RTL 的 rtl/softmax_top1.v 与之逐位一致。

背景：Q0.8 round-half-up 在近并列行会把不同概率折叠成同一个码字。例如 N=256、
x = [-1, 0, -1×254]：FP 最大值在索引 1（1.1326 LSB），其余为 0.9995 LSB，全部舍入为 1，
首索引 argmax 变成 0。原 golden_model.softmax_fixed 自身就输出这一行，所以“与原 golden
逐位一致”和“严格 top-1 = 100%”在这类合法输入上互斥，只能由一个独立的可选构建来满足。

记号（全部为整数运算）：
  p_i   = e_q[i] * r + 2^31              共享乘法器输出（含舍入常数）
  q_i   = min(p_i >> 32, 255)            基线输出（round-half-up + 饱和）
  m     = 首个最大输入的索引（掩码构建：有效元素中的首个最大值）
  k     = q_m；f = p_m[31:26]            v_m - k = (p_m[31:0] - 2^31) / 2^32 ∈ [-1/2, 1/2)
  U     = (k != 255) and (k == 0 or 1/64 <= v_m - k < 1/2)        “抬高最大项”模式
规则：
  U 模式： i<m: out_i = min(q_i, k)，coll |= (q_i >= k)
           i=m: out_m = k + coll
           i>m: out_i = min(q_i, out_m)
  L 模式： i<m: out_i = min(q_i, k-1)                              “压低并列项”模式
           i=m: out_m = k
           i>m: out_i = min(q_i, k)
  全屏蔽行（无有效元素）：不做裁决，输出保持全 0。

性质 1（构造性，与数值无关）：对任意 p，out_m > out_i (i<m) 且 out_m >= out_i (i>m)，
  即输出的首索引 argmax 恒等于 m；而 FP64 参照的首索引 argmax 也是 m（相等输入给出
  相等概率，较小输入给出严格较小概率），所以严格 top-1 = 100%。
性质 2（最小改动）：若基线输出本来就满足性质 1 的不等式，则 out == q，逐位不变。
性质 3（误差）：e_q 对输入单调时 q_i <= k，裁决只有两种改动：
  U：最大项 k -> k+1，|out_m - v_m| <= 1 - 1/64；
  L：并列的较小项 k -> k-1，v_i <= ρ·v_m < ρ·(k + 1/64)，|out_i - v_i| < 1 - (1-ρ)k + ρ/64，
     ρ = e_q(d=1)/e_q(d=0) ≈ e^(-1/8) = 0.8825，k=1 时上界 0.8963。
  并列只可能在 k <= 8 时出现，此时 v 的舍入前误差 < 0.003 LSB（见 self_check 实测），
  所以被裁决元素对 FP64 的误差 < 1 LSB。

另附课程评审建议的对照方案 ceil_floor()（首个最大值向上取整、其余向下取整），
仅用于 scripts/top1_eval.py 的方案比较，未进入 RTL。
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402
import softmax_ref as ref  # noqa: E402

T_LOG2 = 6                      # raise threshold 2^-T_LOG2 LSB (RTL: softmax_top1 parameter T_LOG2)


def first_max_index(q_in, mask=None):
    """Index of the first maximum among the valid elements; None for an all-masked row."""
    q = np.asarray(q_in, dtype=np.int64)
    if mask is None:
        return int(np.argmax(q)) if len(q) else None
    valid = np.flatnonzero(np.asarray(mask, dtype=np.int64))
    if len(valid) == 0:
        return None
    return int(valid[int(np.argmax(q[valid]))])


def products(e_q, r):
    """p_i = e_q[i] * r + 2^31 (the 50-bit output of rtl/softmax_mul25.v with rnd = 1)."""
    return np.asarray(e_q, dtype=np.int64) * int(r) + (1 << 31)


def top1_fix(e_q, r, m_idx, t_log2=T_LOG2):
    """Strict-top-1 requantisation.  Returns (out, info); bit-exact with rtl/softmax_top1.v."""
    return top1_fix_p(products(e_q, r), m_idx, t_log2)


def top1_fix_p(p, m_idx, t_log2=T_LOG2):
    """top1_fix() on the products p_i themselves (m_idx = None: pass-through, all-masked row)."""
    p = np.asarray(p, dtype=np.int64)
    q = np.minimum(p >> 32, 255)
    info = dict(k=-1, u_mode=0, coll=0, n_fix=0)
    if m_idx is None:
        return q, info
    pm = int(p[m_idx])
    k = int(q[m_idx])
    f = (pm >> (32 - t_log2)) & ((1 << t_log2) - 1)
    raise_ok = (f >> (t_log2 - 1)) == 1 and (f & ((1 << (t_log2 - 1)) - 1)) != 0
    u_mode = (k != 255) and (raise_ok or k == 0)
    out = q.copy()
    coll = 0
    if u_mode:
        coll = int(bool((q[:m_idx] >= k).any()))
        out[:m_idx] = np.minimum(q[:m_idx], k)
        top = k + coll
    else:
        out[:m_idx] = np.minimum(q[:m_idx], k - 1)
        top = k
    out[m_idx] = top
    out[m_idx + 1:] = np.minimum(q[m_idx + 1:], top)
    info.update(k=k, u_mode=int(u_mode), coll=coll, n_fix=int((out != q).sum()))
    return out, info


def ceil_floor(e_q, r, m_idx):
    """Comparison scheme (not in RTL): ceil for the first maximum, floor for everything else."""
    v = np.asarray(e_q, dtype=np.int64) * int(r)
    out = v >> 32
    if m_idx is not None:
        out[m_idx] = (int(v[m_idx]) + (1 << 32) - 1) >> 32
    return np.minimum(out, 255)


def base_trace(q_in, mode, hcode, iters, use_seed_lut=False, mask=None):
    """Baseline trace with a full-length e_q (masked elements have e_q = 0)."""
    q_in = np.asarray(q_in, dtype=np.int64)
    if mask is None:
        t = ref.softmax_trace(q_in, mode, hcode, iters, use_seed_lut=use_seed_lut)
        return dict(out=t["out"], acc=int(t["acc"]), r=int(t["r"]), sat=int(t["sat"]),
                    e_q=np.asarray(t["e_q"], dtype=np.int64))
    t = ref.masked_trace(q_in, mask, mode=mode, hcode=hcode, iters=iters, use_seed_lut=use_seed_lut)
    e_full = np.zeros(len(q_in), dtype=np.int64)
    valid = np.flatnonzero(np.asarray(mask, dtype=np.int64))
    if len(valid):
        e_full[valid] = np.asarray(t["e_q"], dtype=np.int64)
    return dict(out=t["out"], acc=int(t["acc"]), r=int(t["r"]), sat=int(t["sat"]), e_q=e_full)


def top1_trace(q_in, mode, hcode, iters, use_seed_lut=False, mask=None):
    """Reference of an EN_TOP1=1 build: baseline (acc, r, sat) + strict-top-1 output."""
    b = base_trace(q_in, mode, hcode, iters, use_seed_lut, mask)
    m_idx = first_max_index(q_in, mask)
    out, info = top1_fix(b["e_q"], b["r"], m_idx)
    if m_idx is not None:
        assert np.array_equal(np.minimum(products(b["e_q"], b["r"]) >> 32, 255), b["out"]), \
            "baseline requant mismatch"
    return dict(out=out, acc=b["acc"], r=b["r"], sat=b["sat"], e_q=b["e_q"], base_out=b["out"],
                m_idx=m_idx, **info)


def strict_top1_ok(q_in, out_q, mask=None):
    """First-index argmax of the output equals the first maximum of the (valid) input."""
    m_idx = first_max_index(q_in, mask)
    if m_idx is None:
        return True
    return int(np.argmax(np.asarray(out_q))) == m_idx


def near_tie_vector(rng, n, spread=2):
    """Random near-tie row: every element within `spread` steps below a random top value."""
    top = int(rng.integers(-128 + spread, 128))
    return (top - rng.integers(0, spread + 1, n)).astype(np.int64)


def top1_adversarial_vectors():
    """Legal INT8 rows that break the strict top-1 of round-half-up, plus rows that exercise
    both tie-break modes, later ties, saturation and the k range of possible collisions."""
    vs = []

    def add(name, v):
        vs.append((name, np.asarray(v, dtype=np.int64)))

    v = np.full(256, -1); v[1] = 0
    add("t1_n256_collapse_idx1", v)                 # all codes 1, max at index 1 (U: raise to 2)
    v = np.full(256, -1); v[255] = 0
    add("t1_n256_collapse_last", v)                 # max arrives last
    v = np.full(256, 0); v[0] = -1
    add("t1_n256_one_low_first", v)                 # v_m = 1.0005 (L: one element lowered)
    add("t1_n256_half_low", [-1] * 128 + [0] * 128)  # v_m = 1.0624 (U; L would lower 128 elements)
    add("t1_n152_forced_floor", [-1] * 151 + [0])   # v_m = 1.9068: all 151 colliders must drop to 1
    add("t1_n115_k2_raise", [-1] * 60 + [0] * 55)   # k = 2 collision, raise to 3
    add("t1_n146_k2_two_levels", [-2] * 40 + [-1] * 60 + [0] * 46)  # L: colliders at d = 1 and d = 2
    add("t1_n89_k3_floor", [-1] * 34 + [0] * 55)    # v_m = 3.0116 (L: 34 elements 3 -> 2)
    add("t1_n65_k4_floor", [-1] * 10 + [0] * 55)    # v_m = 4.0110 (L: 10 elements 4 -> 3)
    add("t1_n47_k5_raise", [-1] * 3 + [0] * 44)     # k = 5 collision, raise to 6
    add("t1_n32_k8_raise", [-1] * 16 + [0] * 16)    # v_m = 8.4993: the largest k that can collide
    add("t1_n210_d2_collide", [-2] * 150 + [0] * 60)  # colliders two steps below the maximum
    add("t1_n200_mixed", [-1, -2, -1, 0] * 50)      # several distinct colliders before the maximum
    add("t1_n256_ties_after", [-1] * 100 + [0] * 156)  # later ties keep the baseline code
    add("t1_n8_k32", [-1] * 7 + [0])                # no collision (k = 36): output must stay baseline
    v = np.full(64, -128); v[63] = 127
    add("t1_n64_dominant_last", v)                  # saturation (k = 255), L mode without effect
    add("t1_n256_all_equal", np.zeros(256))         # m = 0, nothing before the maximum
    add("t1_n2_pair", [-1, 0])
    add("t1_n1_single", [5])
    add("t1_n256_stairs", np.repeat(np.arange(-3, 1), 64))   # ascending plateaus
    add("t1_n256_low_level", np.where(np.arange(256) == 200, -127, -128))  # tie collapse at the INT8 floor
    return vs


def self_check(trials=400):
    import golden_v2 as g2
    rng = np.random.default_rng([20261201, 71])

    print("=== 1. Structural invariant on arbitrary (non-monotonic) products ===")
    n_chk = 0
    for _ in range(20000):
        n = int(rng.integers(1, 40))
        e = rng.integers(0, 131072, n)
        if rng.integers(0, 2):
            e = np.minimum(e, int(rng.integers(1, 131072)))
        r = int(rng.integers(1, (1 << 24) + 1)) >> int(rng.integers(0, 16))
        m = int(rng.integers(0, n))
        out, _ = top1_fix(e, max(r, 1), m)
        assert int(np.argmax(out)) == m and out.min() >= 0 and out.max() <= 255
        n_chk += 1
    print("  %d random frames: first-index argmax(out) == m in every frame" % n_chk)

    print("=== 2. e_q monotonic in the input for every route (q_i <= k precondition) ===")
    d = np.arange(0, 256, dtype=np.int64)
    for hc in range(4):
        e = ref.exp_int(-32 * d, ref.MODE_PLA, hc)
        assert np.all(np.diff(e) <= 0) and e[0] > e[1], "PLA hcode=%d" % hc
    for mode in (ref.MODE_IEXP, ref.MODE_DLUT):
        e = ref.exp_int(-32 * d, mode, 3)
        assert np.all(np.diff(e) <= 0) and e[0] > e[1], "mode %d" % mode
    import golden_ext as ge
    for qmax in range(-128, 128):
        qs = np.arange(-128, qmax + 1)
        kmax = g2.NAT_K_LUT[qmax & 0xFF]
        e_nat = np.array([0 if kmax - g2.NAT_K_LUT[q & 0xFF] >= 17 else
                          (g2.NAT_M20_LUT[q & 0xFF] >> 4) >> (kmax - g2.NAT_K_LUT[q & 0xFF]) for q in qs])
        assert np.all(np.diff(e_nat) >= 0), "online_nat qmax=%d" % qmax
        mb2 = qmax >> 3
        e_b2 = np.array([ge.T20[q & 7] >> (mb2 - (q >> 3) + ge.G) for q in qs])
        assert np.all(np.diff(e_b2) >= 0), "online base-2 qmax=%d" % qmax
        if qmax > -128:
            assert e_nat[-1] > e_nat[-2] and e_b2[-1] > e_b2[-2]
    print("  PLA h=1/0.5/0.25/0.125, i-exp, Direct LUT, online base-2, online natural: monotonic, strict at the top")

    print("=== 3. Near-tie rows: strict top-1, error of the modified elements, pre-rounding error ===")
    cfgs = [("PLA h=0.125 LOD 4NR", ref.MODE_PLA, 3, 4, False),
            ("Direct LUT seed 2NR", ref.MODE_DLUT, 3, 2, True), ("Direct LUT seed 1NR", ref.MODE_DLUT, 3, 1, True),
            ("online nat seed 2NR", ref.MODE_ONLINE_NAT, 3, 2, True),
            ("online nat seed 1NR", ref.MODE_ONLINE_NAT, 3, 1, True)]
    for name, mode, hc, it, seed in cfgs:
        rows = fixed = 0
        base_bad = 0
        worst_fix = worst_pre = worst_all = 0.0
        vecs = [v for _, v in top1_adversarial_vectors()]
        for n in (8, 49, 64, 128, 256):
            vecs += [near_tie_vector(rng, n, int(rng.integers(1, 4))) for _ in range(trials)]
        for v in vecs:
            t = top1_trace(v, mode, hc, it, seed)
            fp = ref.fp_reference(v, mode) * 256.0
            assert strict_top1_ok(v, t["out"])
            base_bad += int(not strict_top1_ok(v, t["base_out"]))
            err = np.abs(t["out"] - fp)
            worst_all = max(worst_all, float(err.max()))
            ch = t["out"] != t["base_out"]
            rows += 1
            if ch.any():
                fixed += 1
                worst_fix = max(worst_fix, float(err[ch].max()))
                pre = np.abs(t["e_q"] * t["r"] / 4294967296.0 - fp)
                worst_pre = max(worst_pre, float(pre[ch].max()), float(pre[t["m_idx"]]))
        print("  %-20s rows=%5d baseline strict misses=%4d tie-broken rows=%4d | strict top-1 100%% | "
              "MAX=%.4f LSB, modified elements MAX=%.4f LSB, their pre-rounding error <= %.5f LSB" %
              (name, rows, base_bad, fixed, worst_all, worst_fix, worst_pre))
        assert worst_all <= 1.0 and worst_fix < 1.0 and worst_pre < 2.0 ** -T_LOG2

    print("=== 4. Adversarial rows (Direct LUT + 2NR): baseline vs strict-top-1 output ===")
    for name, v in top1_adversarial_vectors():
        t = top1_trace(v, ref.MODE_DLUT, 3, 2, True)
        fp = gm.softmax_fp32(v / 8.0) * 256.0
        print("  %-24s N=%3d m=%3d k=%3d %s coll=%d fix=%3d | base argmax=%3d strict=%d | MAX %.4f -> %.4f LSB, "
              "sum %.4f -> %.4f" %
              (name, len(v), t["m_idx"], t["k"], "U" if t["u_mode"] else "L", t["coll"], t["n_fix"],
               int(np.argmax(t["base_out"])), int(strict_top1_ok(v, t["out"])),
               float(np.abs(t["base_out"] - fp).max()), float(np.abs(t["out"] - fp).max()),
               t["base_out"].sum() / 256.0, t["out"].sum() / 256.0))


if __name__ == "__main__":
    self_check()
