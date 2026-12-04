#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
softmax_ref.py —— 对资料包 golden_model.py（本目录下为未改动副本）的薄封装。

所有整数运算都直接调用 golden_model 的函数（pla_coeffs / exp_pla_int / exp_iexp_int /
recip_int / softmax_fixed），本文件只做三件事：
  1) softmax_trace(): 把 golden 的中间量（acc、r、饱和个数、e_q）暴露出来，供 RTL 内部节点比对；
     并断言其输出与 golden_model.softmax_fixed() 完全一致（防止封装层引入偏差）。
  2) 用例生成（边界用例直接复用 golden_model.boundary_vectors）。
  3) 定点 vs FP32 的误差指标（复用 golden_model.metrics / softmax_fp32）。
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402

# cfg_h 编码：h = 2^-cfg_h
H_OF_CODE = {0: 1.0, 1: 0.5, 2: 0.25, 3: 0.125}
NSEG_OF_CODE = {0: 16, 1: 32, 2: 64, 3: 128}
MODE_PLA, MODE_IEXP, MODE_ONLINE = 0, 1, 3
MODE_NAME = {0: "pla", 1: "iexp", 3: "online2"}

_coeffs = {}


def coeffs(hcode):
    """golden 的 PLA 整数系数 (w_q, b_q, lo_q, h_q)。"""
    if hcode not in _coeffs:
        _coeffs[hcode] = gm.pla_coeffs(H_OF_CODE[hcode])
    return _coeffs[hcode]


def exp_int(q_x, mode, hcode):
    if mode == MODE_PLA:
        return gm.exp_pla_int(q_x, *coeffs(hcode))
    return gm.exp_iexp_int(q_x)


def cfg_name(mode, hcode, iters):
    if mode == MODE_PLA:
        return "pla_h%g_it%d" % (H_OF_CODE[hcode], iters)
    if mode == MODE_ONLINE:
        return "online2_it%d" % iters
    return "iexp_it%d" % iters


def softmax_trace(q_in, mode=MODE_PLA, hcode=1, iters=4, check=True, seedlut=False):
    """与 golden_model.softmax_fixed 相同的运算序列，额外返回中间量。
    mode=3（加分项 online base-2）转到 golden_ext.online_trace()。
    seedlut=True（P1-4 可选 SEED_LUT 倒数构建）改用 golden_seed 的尾数种子倒数，
    参照换成 golden_seed.softmax_fixed_seed / online 的 seed 版，不与主设计 golden 混用。"""
    q_in = np.asarray(q_in, dtype=np.int64)
    if mode == MODE_ONLINE:
        import golden_ext
        if seedlut:
            return _online_trace_seed(q_in, iters)
        return golden_ext.online_trace(q_in, iters)
    q_x = np.round(q_in * (1 << gm.F_X) / gm.S_IN).astype(np.int64)
    q_x = q_x - q_x.max()
    e_q = exp_int(q_x, mode, hcode)
    acc = int(e_q.sum())
    if seedlut:
        import golden_seed
        r = int(golden_seed.recip_seedlut_int(np.array([acc]), iters=iters)[0])
    else:
        r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    sh = gm.F_E + gm.F_R - gm.F_O
    raw = (e_q * r + (1 << (sh - 1))) >> sh
    out = np.clip(raw, 0, (1 << gm.F_O) - 1).astype(np.int64)
    if check:
        if seedlut:
            import golden_seed
            ref = golden_seed.softmax_fixed_seed(q_in, MODE_NAME[mode], H_OF_CODE[hcode], iters,
                                                 coeffs(hcode) if mode == MODE_PLA else None)
        else:
            ref = gm.softmax_fixed(q_in, MODE_NAME[mode], H_OF_CODE[hcode], iters,
                                   coeffs(hcode) if mode == MODE_PLA else None)
        assert np.array_equal(ref, out), "trace != golden softmax_fixed"
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()), e_q=e_q, q_x=q_x)


def _online_trace_seed(q_in, iters):
    """online base-2 路线 + SEED_LUT 倒数（golden_ext 的累加/输出，倒数换 golden_seed）。"""
    import golden_ext as ge
    import golden_seed
    q = [int(v) for v in q_in]
    m, s, renorms = None, 0, 0
    for v in q:
        hi, lo = v >> 3, v & 7
        if m is None:
            m = hi
        elif hi > m:
            s >>= (hi - m)
            m = hi
            renorms += 1
        s += ge.T20[lo] >> (m - hi)
    acc = s >> ge.G
    r = int(golden_seed.recip_seedlut_int(np.array([acc]), iters=iters)[0])
    e = np.array([ge.T20[v & 7] >> (m - (v >> 3) + ge.G) for v in q], dtype=np.int64)
    raw = (e * r + (1 << 31)) >> 32
    out = np.clip(raw, 0, 255).astype(np.int64)
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()), m=m, renorms=renorms, e_q=e)


def seg_index(q_x, hcode):
    """PLA 段索引（仅域内元素，域外=-1），用于覆盖率交叉核对。"""
    _, _, lo_q, h_q = coeffs(hcode)
    idx = np.clip((q_x - lo_q) // h_q, 0, NSEG_OF_CODE[hcode] - 1)
    return np.where(q_x < lo_q, -1, idx)


def boundary_vectors(n):
    return gm.boundary_vectors(n)


def adversarial_vectors():
    """P0-1 定向对抗边界向量（全部为合法 INT8 输入，S=1/8）。

    第三方验收复核给出的 4 类反例，用于区分“原随机+6 边界测试集指标”与
    “全合法 INT8 输入空间边界”。每条都已与 golden_model 逐位核对：
      adv_mid37_n128   : N=128 [0, -37×127]  -37/8=-4.625 恰落 h=0.25 段中点，
                         凸函数线性插值正偏在 127 个尾项累加 -> h=0.25 MAX=1.0279 LSB（超标），
                         h=0.125 MAX=0.1179 LSB（通过）。
      adv_mid57_n236   : N=236 [0, -57×235]  -57/8=-7.125 同落 h=0.25 段中点，
                         235 个尾项放大分母正偏 -> h=0.25 MAX=1.2867 LSB（超标），
                         h=0.125 MAX=0.2867 LSB（通过）。
      adv_near_tie_n256: N=256 [-1, 0, -1×254] 近并列输入，Q0.8 把全行折叠成同一编码 1，
                         严格 argmax 索引从 1 偏到 0（top-1 严格口径不成立），
                         并列感知 top-1 仍成立；h=0.25/0.125 均如此（量化固有）。
      adv_sum_knife_n255: N=255 [0×8, -28×247] 尾项真实概率×256=0.50007 恰越过 round-half-up
                         进位门槛，247 个尾项同向进位成 1 -> 输出和=1.4961（+49.6%），
                         h=0.25/0.125 均如此（Q0.8 舍入固有上限，MAX 仍 ≤1 LSB）。
    注：复核建议表中写作“-31×247 类构造”，经逐位复算，精确复现 1.4961 的尾项值为 -28。
    """
    return [
        ("adv_mid37_n128", np.array([0] + [-37] * 127, dtype=np.int64)),
        ("adv_mid57_n236", np.array([0] + [-57] * 235, dtype=np.int64)),
        ("adv_near_tie_n256", np.array([-1, 0] + [-1] * 254, dtype=np.int64)),
        ("adv_sum_knife_n255", np.array([0] * 8 + [-28] * 247, dtype=np.int64)),
    ]


def adversarial_for_n(n):
    """长度恰为 n 的对抗向量（用于按 N 分组的回归/扫描）。"""
    return [(name, v) for name, v in adversarial_vectors() if len(v) == n]


def random_vector(rng, n, dist):
    if dist == "attn":
        x = rng.normal(0.0, 4.0, n)
        return np.clip(np.round(x * gm.S_IN), -128, 127).astype(np.int64)
    return rng.integers(-128, 128, n).astype(np.int64)


def fp_metrics(q_in, out_q):
    """定点输出 vs FP32(float64 计算) softmax 的误差。"""
    ref = gm.softmax_fp32(np.asarray(q_in, dtype=np.float64) / gm.S_IN)
    return gm.metrics(ref, np.asarray(out_q, dtype=np.int64))


def fp_reference(q_in, mode):
    """FP reference of the function a mode implements (base-e softmax, or base-2 for mode 3)."""
    x = np.asarray(q_in, dtype=np.float64) / gm.S_IN
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.softmax2_fp(x)
    return gm.softmax_fp32(x)
