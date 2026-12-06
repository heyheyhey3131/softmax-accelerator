#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
softmax_ref.py —— 对 golden_model.py（原始基线）、golden_ext.py（base-2 online）
与 golden_v2.py（v2 Direct 95-LUT / 32-entry Seed-LUT NR / 自然底 Online）的统一封装。
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402
import golden_v2 as g2     # noqa: E402

# cfg_h 编码：h = 2^-cfg_h
H_OF_CODE = {0: 1.0, 1: 0.5, 2: 0.25, 3: 0.125}
NSEG_OF_CODE = {0: 16, 1: 32, 2: 64, 3: 128}
MODE_PLA, MODE_IEXP, MODE_DLUT, MODE_ONLINE, MODE_ONLINE_NAT = 0, 1, 2, 3, 4
MODE_NAME = {0: "pla", 1: "iexp", 2: "dlut", 3: "online2", 4: "online_nat"}

_coeffs = {}


def coeffs(hcode):
    """golden 的 PLA 整数系数 (w_q, b_q, lo_q, h_q)。"""
    if hcode not in _coeffs:
        _coeffs[hcode] = gm.pla_coeffs(H_OF_CODE[hcode])
    return _coeffs[hcode]


def exp_int(q_x, mode, hcode):
    if mode == MODE_PLA:
        return gm.exp_pla_int(q_x, *coeffs(hcode))
    if mode == MODE_DLUT:
        d = (-q_x) >> 5
        return g2.exp_direct_lut_int(d)
    return gm.exp_iexp_int(q_x)


def cfg_name(mode, hcode, iters):
    if mode == MODE_PLA:
        return "pla_h%g_it%d" % (H_OF_CODE[hcode], iters)
    if mode == MODE_DLUT:
        return "dlut_it%d" % iters
    if mode == MODE_ONLINE:
        return "online2_it%d" % iters
    if mode == MODE_ONLINE_NAT:
        return "online_nat_it%d" % iters
    return "iexp_it%d" % iters


def softmax_trace(q_in, mode=MODE_PLA, hcode=1, iters=4, check=True, use_seed_lut=False):
    """返回定点输出及中间量 (acc, r, sat, e_q)。
    mode=0 (PLA) / 1 (i-exp): 原 golden_model.softmax_fixed（当 use_seed_lut=False 时做严格断言）；
    mode=2 (Direct 95-LUT):   golden_v2.direct_lut_trace；
    mode=3 (online base-2):   golden_ext.online_trace；
    mode=4 (online nat):      golden_v2.online_nat_trace。
    """
    q_in = np.asarray(q_in, dtype=np.int64)
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.online_trace(q_in, iters)
    if mode == MODE_DLUT:
        return g2.direct_lut_trace(q_in, iters=iters, use_seed_lut=use_seed_lut)
    if mode == MODE_ONLINE_NAT:
        return g2.online_nat_trace(q_in, iters=iters, use_seed_lut=use_seed_lut)
    q_x = np.round(q_in * (1 << gm.F_X) / gm.S_IN).astype(np.int64)
    q_x = q_x - q_x.max()
    e_q = exp_int(q_x, mode, hcode)
    acc = int(e_q.sum())
    if use_seed_lut:
        r = g2.recip_seed_scalar(acc, iters)
    else:
        r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    sh = gm.F_E + gm.F_R - gm.F_O
    raw = (e_q * r + (1 << (sh - 1))) >> sh
    out = np.clip(raw, 0, (1 << gm.F_O) - 1).astype(np.int64)
    if check and not use_seed_lut:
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
    """定点输出 vs 高精度浮点（float64）自然底 softmax 的误差。"""
    ref = gm.softmax_fp32(np.asarray(q_in, dtype=np.float64) / gm.S_IN)
    return gm.metrics(ref, np.asarray(out_q, dtype=np.int64))


def fp_reference(q_in, mode):
    """FP reference of the function a mode implements (base-e softmax for 0/1/2/4; base-2 for legacy mode 3)."""
    x = np.asarray(q_in, dtype=np.float64) / gm.S_IN
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.softmax2_fp(x)
    return gm.softmax_fp32(x)


def masked_trace(q_in, mask, mode=MODE_DLUT, hcode=3, iters=2, use_seed_lut=True):
    """Attention-Mask full datapath reference (EN_MASK=1), supporting all 5 modes (0/1/2/3/4).
    mask[i]=1 valid, 0 masked -> output forced to 0; all-masked row -> acc=0, prot=1, r=recip(65536), out=0.
    """
    q_in = np.asarray(q_in, dtype=np.int64)
    m = np.asarray(mask, dtype=np.int64).astype(bool)
    n = len(q_in)
    out = np.zeros(n, dtype=np.int64)
    valid = np.flatnonzero(m)
    if len(valid) == 0:
        r = g2.recip_seed_scalar(65536, iters) if use_seed_lut else int(gm.recip_int(np.array([65536]), iters=iters)[0])
        return dict(out=out, acc=0, r=r, sat=0, any_valid=0, n_valid=0, e_q=np.zeros(n, dtype=np.int64))
    sub = q_in[valid]
    t = softmax_trace(sub, mode=mode, hcode=hcode, iters=iters, use_seed_lut=use_seed_lut)
    out[valid] = t["out"]
    return dict(out=out, acc=int(t["acc"]), r=int(t["r"]), sat=int(t["sat"]),
                any_valid=1, n_valid=int(len(valid)), e_q=t.get("e_q"))


def fp_reference_masked(q_in, mask, mode=MODE_DLUT):
    """FP reference of masked softmax: softmax on valid elements, 0 on masked elements."""
    q_in = np.asarray(q_in, dtype=np.int64)
    m = np.asarray(mask, dtype=np.int64).astype(bool)
    p = np.zeros(len(q_in), dtype=np.float64)
    valid = np.flatnonzero(m)
    if len(valid):
        p[valid] = fp_reference(q_in[valid], mode)
    return p
