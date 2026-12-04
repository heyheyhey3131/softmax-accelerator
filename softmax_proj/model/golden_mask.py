#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
golden_mask.py —— Attention Mask 完整数据通路语义的独立定点 golden（P1-3 加分扩展）。

掩码语义（与 rtl/softmax_top.v 的 EN_MASK=1 构建逐位一致）：
  s_axis_tuser = 1 表示该元素有效（参与归一化），0 表示被屏蔽。
  - 被屏蔽元素不参与 running max、不参与 exp 累加（e_q=0）、输出强制 0；
  - 有效元素的输出 = 对“有效子序列”做 safe softmax 的结果（与把屏蔽元素删掉后
    调用 golden_model / golden_ext 完全一致，因为 max/sum/renorm 只由有效元素驱动）；
  - 全屏蔽行（any_valid=0）：acc=0，倒数单元除零保护取 s_q=65536（prot=1），
    输出全 0；帧周期与正常行相同（不跳过倒数，保持 FSM 一致）。

本文件不修改 golden_model.py / golden_ext.py，只把有效子序列交给它们计算，
再把结果散射回原长度、屏蔽位置 0。online 路线的 renorm 截断与到达顺序有关，
但屏蔽元素不触发任何更新，故有效子序列的 online_trace 与全序列跳过屏蔽逐位一致。
"""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402
import softmax_ref as ref  # noqa: E402


def mask_trace(q_in, mask, mode=ref.MODE_PLA, hcode=3, iters=4, seedlut=False):
    """返回 dict(out, acc, r, sat, any_valid, n_valid)，与 EN_MASK=1 RTL 逐位一致。"""
    q_in = np.asarray(q_in, dtype=np.int64)
    mask = np.asarray(mask, dtype=np.int64).astype(bool)
    n = len(q_in)
    out = np.zeros(n, dtype=np.int64)
    valid = np.flatnonzero(mask)
    if len(valid) == 0:
        # 全屏蔽：acc=0 -> RTL 保护取 s_q=65536 -> r = recip(65536) = 2^24（与 iters 无关）。
        # 注意 golden_model.recip_int 内部把 acc 钳到 1（不是 65536），故这里显式传 65536，
        # 与 RTL 的 guard（s_q=max(acc,65536)）及倒数单元测试的口径一致。
        if seedlut:
            import golden_seed
            r = int(golden_seed.recip_seedlut_int(np.array([65536]), iters=iters)[0])
        else:
            r = int(gm.recip_int(np.array([65536]), iters=iters)[0])
        return dict(out=out, acc=0, r=r, sat=0, any_valid=0, n_valid=0, e_q=np.zeros(n, dtype=np.int64))
    sub = q_in[valid]
    t = ref.softmax_trace(sub, mode, hcode, iters, seedlut=seedlut)
    out[valid] = t["out"]
    return dict(out=out, acc=int(t["acc"]), r=int(t["r"]), sat=int(t["sat"]),
                any_valid=1, n_valid=int(len(valid)), e_q=t.get("e_q"))


def fp_reference_masked(q_in, mask, mode=ref.MODE_PLA):
    """掩码 softmax 的浮点参照：有效元素做 softmax，屏蔽元素 0（轨 2 用）。"""
    q_in = np.asarray(q_in, dtype=np.float64) / gm.S_IN
    mask = np.asarray(mask, dtype=bool)
    p = np.zeros(len(q_in), dtype=np.float64)
    valid = np.flatnonzero(mask)
    if len(valid):
        if mode == ref.MODE_ONLINE:
            import golden_ext
            p[valid] = golden_ext.softmax2_fp(q_in[valid])
        else:
            p[valid] = gm.softmax_fp32(q_in[valid])
    return p
