#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
golden_ext.py —— 加分项 2 的定点 golden：online 单 pass softmax（base-2，移位 renorm）。

资料包的 golden_model.py 不含 online 模式，这里按 Softermax / Milakov-Gimelshein 的思路
自定义整数规格（RTL 的 cfg_mode=3 与之 bit-exact），倒数与 requant 仍然调用资料包 golden
的 recip_int()，保持与主设计同一套后端。

函数：softmax2(x)_i = 2^{x_i} / sum_j 2^{x_j}，x = q/8（INT8，S=1/8）。
注意它与 e 为底的 softmax 不是同一个函数（相当于 softmax(x·ln2)），误差要单独对 FP 的
base-2 softmax 评估（见 online_metrics / scripts/online_eval.py）。

整数规格（G = 4 个保护位）：
  hi = q >> 3（向下取整的整数部分，-16..15），lo = q & 7（小数部分，单位 1/8）
  T20[lo] = round(2^(lo/8) * 2^20)                          # Q1.20，8 项查找表
  单 pass（与输入到达顺序一致）：
      m = hi_0;  S = 0
      对每个元素：若 hi > m： S = S >> (hi - m)（截断）; m = hi      # renorm = 右移
                  S = S + (T20[lo] >> (m - hi))                     # 截断
  acc = S >> 4                                               # Q.16，>= 65536
  r   = recip_int(acc, iters)                                # 资料包 golden
  第二遍（输出）：e_i = T20[lo_i] >> (m - hi_i + 4)          # Q.16，<= 120057
                  out_i = clip((e_i * r + 2^31) >> 32, 0, 255)
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402

G = 4
T20 = [int(round(2.0 ** (i / 8.0) * (1 << 20))) for i in range(8)]


def softmax2_fp(x):
    """FP reference of the base-2 softmax."""
    x = np.asarray(x, dtype=np.float64)
    e = np.exp2(x - x.max())
    return e / e.sum()


def online_trace(q_in, iters=4):
    """Integer online softmax; returns dict(out, acc, r, sat, m, renorms)."""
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
        s += T20[lo] >> (m - hi)
    acc = s >> G
    r = int(gm.recip_int(np.array([acc]), iters=iters)[0])
    e = np.array([T20[v & 7] >> (m - (v >> 3) + G) for v in q], dtype=np.int64)
    raw = (e * r + (1 << 31)) >> 32
    out = np.clip(raw, 0, 255).astype(np.int64)
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()), m=m, renorms=renorms, e_q=e)


def online_metrics(q_in, out_q):
    """Fixed-point online output vs FP base-2 softmax."""
    ref = softmax2_fp(np.asarray(q_in, dtype=np.float64) / gm.S_IN)
    return gm.metrics(ref, np.asarray(out_q, dtype=np.int64))
