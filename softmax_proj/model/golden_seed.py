#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
golden_seed.py —— 可选 SEED_LUT 倒数路线的独立定点 golden（P1-4 加分实验）。

主设计的倒数（golden_model.recip_int）用 LOD 种子 r0=2^(24-k)，需要 iters=4 才收敛到
Q0.8 输出误差 ≤1 LSB。本路线改用“归一化尾数种子表”：把 s_q 归一化到 m∈(0.5,1]，
用 64 项表直接给出接近 2^24/m 的种子，再走同一套 Newton–Raphson。种子相对误差
≤1/64（约 1.5%），因此 iters=1~2 即可达到 LOD+iters=4 的输出精度，倒数延迟从
42 拍降到 12~22 拍。

整数规格（与 rtl/softmax_recip.v 的 SEED_LUT=1 分支逐位一致）：
  s_q = max(acc, 65536)                         Q0.16
  k   = bit_length(s_q-1) - 16   (0..9)         与主设计同一个 LOD
  norm = s_q << (9 - k)          (= m * 2^25, m∈(0.5,1])
  idx  = 63 if norm[25] else norm[23:18]        64 项尾数索引
  seed = floor(2^24 / m_up),  m_up = 0.5 + (idx+1)/128   （表上边缘取整，保证 s_q*r0 ≤ 2^40）
  r0   = seed >> k
  repeat iters:  sr = (s_q*r)>>16 ;  r = (r*(2*2^24 - sr))>>24   （与 golden_model 完全相同）

种子表由 model/gen_seed_rom.py 生成 rtl/softmax_seed_rom.v；本文件是该表的独立参照。
注意：SEED_LUT 路线的 r 与 golden_model.recip_int 不同（种子不同），因此它有自己的
golden（本文件），不与主设计的 bit-exact 红线混用；主设计默认 SEED_LUT=0 行为不变。
"""
import math
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402

NSEED = 64


def seed_table(nentry=NSEED):
    """64 项归一化尾数种子（25 bit，∈[2^24,2^25)）。上边缘 floor 保证 s_q*r0 ≤ 2^40。

    种子向下取整到 512(=2^9) 的倍数：k∈[0,9]，故 (seed-1)>>k == (seed>>k)-1，
    RTL 可直接把 ROM 存为 seed-1 再右移 k 得到 rm=r-1，省掉 24 bit 减法器（关键路径）。
    取整引入的相对误差 ≤256/2^24≈1.5e-5，远小于 1/64 的分箱误差，可忽略。
    """
    raw = [int(math.floor((1 << 24) / (0.5 + (idx + 1) / (2.0 * nentry)))) for idx in range(nentry)]
    return [(v // 512) * 512 for v in raw]


SEED = seed_table()


def lod_k(s_q):
    p = int(s_q).bit_length() - 1
    return p - 16 + (int(s_q) != (1 << p))


def seed_index(s_q):
    k = lod_k(s_q)
    norm = int(s_q) << (9 - k)
    return 63 if (norm >> 25) & 1 else (norm >> 18) & 63


def recip_seedlut_int(acc, iters=2):
    """SEED_LUT 倒数（标量或 numpy 数组），与 RTL SEED_LUT=1 逐位一致。"""
    arr = np.atleast_1d(np.asarray(acc, dtype=np.int64))
    out = []
    for a in arr:
        s_q = max(int(a), 65536)
        k = lod_k(s_q)
        r = SEED[seed_index(s_q)] >> k
        for _ in range(int(iters)):
            sr = (s_q * r) >> 16
            r = (r * ((2 << 24) - sr)) >> 24
        out.append(r)
    return np.array(out, dtype=np.int64)


def softmax_fixed_seed(q_in, mode="pla", h=0.125, iters=2, coeffs=None):
    """与 golden_model.softmax_fixed 相同的 exp/requant，仅倒数换成 SEED_LUT。"""
    import softmax_ref as ref
    q_in = np.asarray(q_in, dtype=np.int64)
    q_x = np.round(q_in * (1 << gm.F_X) / gm.S_IN).astype(np.int64)
    q_x = q_x - q_x.max()
    if mode == "pla":
        if coeffs is None:
            coeffs = gm.pla_coeffs(h)
        e_q = gm.exp_pla_int(q_x, *coeffs)
    else:
        e_q = gm.exp_iexp_int(q_x)
    acc = int(e_q.sum())
    r = int(recip_seedlut_int(np.array([acc]), iters=iters)[0])
    out = (e_q * r + (1 << (gm.F_E + gm.F_R - gm.F_O - 1))) >> (gm.F_E + gm.F_R - gm.F_O)
    return np.clip(out, 0, (1 << gm.F_O) - 1).astype(np.int64)
