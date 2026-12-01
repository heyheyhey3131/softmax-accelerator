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


def softmax_trace(q_in, mode=MODE_PLA, hcode=1, iters=4, check=True):
    """与 golden_model.softmax_fixed 相同的运算序列，额外返回中间量。
    mode=3（加分项 online base-2）转到 golden_ext.online_trace()。"""
    q_in = np.asarray(q_in, dtype=np.int64)
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.online_trace(q_in, iters)
    q_x = np.round(q_in * (1 << gm.F_X) / gm.S_IN).astype(np.int64)
    q_x = q_x - q_x.max()
    e_q = exp_int(q_x, mode, hcode)
    acc = int(e_q.sum())
    r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    sh = gm.F_E + gm.F_R - gm.F_O
    raw = (e_q * r + (1 << (sh - 1))) >> sh
    out = np.clip(raw, 0, (1 << gm.F_O) - 1).astype(np.int64)
    if check:
        ref = gm.softmax_fixed(q_in, MODE_NAME[mode], H_OF_CODE[hcode], iters,
                               coeffs(hcode) if mode == MODE_PLA else None)
        assert np.array_equal(ref, out), "trace != golden_model.softmax_fixed"
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()), e_q=e_q, q_x=q_x)


def seg_index(q_x, hcode):
    """PLA 段索引（仅域内元素，域外=-1），用于覆盖率交叉核对。"""
    _, _, lo_q, h_q = coeffs(hcode)
    idx = np.clip((q_x - lo_q) // h_q, 0, NSEG_OF_CODE[hcode] - 1)
    return np.where(q_x < lo_q, -1, idx)


def boundary_vectors(n):
    return gm.boundary_vectors(n)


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
