#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_vectors.py —— 由 golden_model.py 生成回归激励 + 期望输出（固定随机种子）。

顶层 TB 记录格式（见 tb/tb_softmax_top.v）：
    id cfgN len mode hcode iters flags exp_acc exp_r exp_sat
    <len 个输入字节(hex)>
    <len 个期望输出字节(hex)>
旁路文件 <group>.meta.csv 记录每条向量的用例类别，供 Python 侧独立比对与误差统计。
"""
import os

import numpy as np

from common import SIM_DIR  # noqa: F401  (also puts model/ on sys.path)
import golden_model as gm
import softmax_ref as ref

BASE_SEED = 20261201
N_LIST = [8, 64, 128, 256]
# (mode, hcode, iters): PLA h in {1,0.5,0.25,0.125} x iters {2,3,4}  +  i-exp x iters {2,3,4}
CFGS = [(0, h, it) for h in range(4) for it in (2, 3, 4)] + [(1, 1, it) for it in (2, 3, 4)]
DEFAULT_CFG = (0, 3, 4)
STALL_PATTERN = [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 3]   # 3/16 of the random trials are stalled


class StimWriter:
    def __init__(self, path, first_id=0):
        self.path = path
        self.f = open(path, "w", encoding="ascii", newline="\n")
        self.m = open(os.path.splitext(path)[0] + ".meta.csv", "w", encoding="ascii", newline="\n")
        self.m.write("id,kind,len,cfgn,mode,hcode,iters,flags\n")
        self.next_id = first_id
        self.count = 0

    def add(self, kind, vec, mode, hcode, iters, flags=0, cfgn=None, mask=None, seedlut=False):
        vec = np.asarray(vec, dtype=np.int64)
        n = len(vec)
        if cfgn is None:
            cfgn = n
        if mask is not None:
            import golden_mask
            mask = np.asarray(mask, dtype=np.int64)
            t = golden_mask.mask_trace(vec, mask, mode, hcode, iters, seedlut=seedlut)
            flags |= 8                                   # bit3: a per-element mask line follows
        else:
            t = ref.softmax_trace(vec, mode, hcode, iters, seedlut=seedlut)
        self.f.write("%d %d %d %d %d %d %d %d %d %d\n" %
                     (self.next_id, cfgn, n, mode, hcode, iters, flags, t["acc"], t["r"], t["sat"]))
        self.f.write(" ".join("%02x" % (int(v) & 0xFF) for v in vec) + "\n")
        self.f.write(" ".join("%02x" % int(v) for v in t["out"]) + "\n")
        if mask is not None:
            self.f.write(" ".join("%02x" % (int(m) & 0xFF) for m in mask) + "\n")
        self.m.write("%d,%s,%d,%d,%d,%d,%d,%d\n" % (self.next_id, kind, n, cfgn, mode, hcode, iters, flags))
        self.next_id += 1
        self.count += 1

    def close(self):
        self.f.close()
        self.m.close()


def add_cfg_block(w, rng, n, cfg, n_uniform, n_attn, stalled_boundary=False):
    mode, hcode, iters = cfg
    for name, v in ref.boundary_vectors(n):
        w.add(name, v, mode, hcode, iters, 0)
    # P0-1 directed adversarial boundary vectors whose length matches this group
    for name, v in ref.adversarial_for_n(n):
        w.add(name, v, mode, hcode, iters, 0)
    if stalled_boundary:
        for name, v in ref.boundary_vectors(n):
            w.add(name, v, mode, hcode, iters, 3)
    for t in range(n_uniform):
        w.add("uniform", ref.random_vector(rng, n, "uniform"), mode, hcode, iters, STALL_PATTERN[t % 16])
    for t in range(n_attn):
        w.add("attn", ref.random_vector(rng, n, "attn"), mode, hcode, iters, STALL_PATTERN[(t + 8) % 16])


def gen_main_group(path, n, trials_default, trials_other, first_id):
    """All 15 configurations for one vector length."""
    rng = np.random.default_rng([BASE_SEED, n])
    w = StimWriter(path, first_id)
    for cfg in CFGS:
        tr = trials_default if cfg == DEFAULT_CFG else trials_other
        add_cfg_block(w, rng, n, cfg, tr, tr, stalled_boundary=(cfg == DEFAULT_CFG or cfg == (1, 1, 4)))
    w.close()
    return w.count


def gen_misc_group(path, n_mixed, first_id):
    """Odd lengths, tlast variants, cfg_N clamp, run-time reconfiguration between frames."""
    rng = np.random.default_rng([BASE_SEED, 9999])
    w = StimWriter(path, first_id)
    # arbitrary (non power-of-two) lengths, both routes
    for n in (1, 2, 3, 5, 7, 9, 13, 31, 100, 129, 200, 255):
        for cfg in (DEFAULT_CFG, (0, 2, 3), (1, 1, 4)):
            for name, v in ref.boundary_vectors(n):
                w.add("len%d_%s" % (n, name), v, *cfg)
            for t in range(6):
                w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), *cfg, flags=(0, 3)[t & 1])
                w.add("len%d_attn" % n, ref.random_vector(rng, n, "attn"), *cfg, flags=(0, 1, 2)[t % 3])
    # P0-1: full directed adversarial set (incl. odd lengths 236/255), h=0.25 vs h=0.125 vs i-exp
    for cfg in ((0, 2, 4), (0, 3, 4), (1, 1, 4)):
        for name, v in ref.adversarial_vectors():
            w.add(name, v, *cfg)
    # early tlast: cfg_N larger than the frame, frame terminated by tlast
    for n, cfgn in ((8, 256), (64, 128), (100, 256), (255, 256), (17, 64)):
        for t in range(4):
            w.add("early_tlast", ref.random_vector(rng, n, "attn"), *DEFAULT_CFG, flags=(0, 3)[t & 1], cfgn=cfgn)
    # missing tlast: frame terminated by the cfg_N counter
    for n in (8, 64, 256):
        for t in range(4):
            w.add("no_tlast", ref.random_vector(rng, n, "uniform"), *DEFAULT_CFG, flags=4 | (0, 3)[t & 1])
    # cfg_N out of range: 0 -> 1 element, >256 -> 256 elements
    w.add("cfgn0", ref.random_vector(rng, 1, "uniform"), *DEFAULT_CFG, flags=0, cfgn=0)
    for cfgn in (257, 300, 512, 1023):
        w.add("cfgn_gt256", ref.random_vector(rng, 256, "attn"), *DEFAULT_CFG, flags=0, cfgn=cfgn)
    # iters outside 2..4 (0,1,5,6,7) still follow golden recip_int(iters)
    for it in (0, 1, 5, 6, 7):
        for n in (8, 128):
            for t in range(4):
                w.add("iters%d" % it, ref.random_vector(rng, n, ("uniform", "attn")[t & 1]), 0, 1, it)
                w.add("iters%d" % it, ref.random_vector(rng, n, ("uniform", "attn")[t & 1]), 1, 1, it)
    # run-time reconfiguration: every frame has a random N / route / h / iters / stall mode
    lens = [8, 16, 32, 64, 128, 256, 11, 77, 150]
    for t in range(n_mixed):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = CFGS[int(rng.integers(0, len(CFGS)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        w.add("mixed_" + dist, ref.random_vector(rng, n, dist), *cfg, flags=int(rng.integers(0, 4)))
    w.close()
    return w.count


def gen_variant_group(path, fix_mode, fix_h, trials, first_id):
    """Reduced stimulus for a single-route build (FIX_MODE / FIX_H generics)."""
    rng = np.random.default_rng([BASE_SEED, 7000 + 10 * fix_mode + fix_h + 1])
    w = StimWriter(path, first_id)
    hcode = fix_h if fix_mode == 0 else 1
    for n in N_LIST:
        for it in (2, 3, 4):
            add_cfg_block(w, rng, n, (fix_mode, hcode, it), trials if it == 4 else trials // 4,
                          trials if it == 4 else trials // 4)
    w.close()
    return w.count


def gen_online_group(path, trials, first_id):
    """Bonus: online single-pass base-2 softmax (cfg_mode = 3) on a DUT built with EN_ONLINE=1."""
    rng = np.random.default_rng([BASE_SEED, 3333])
    w = StimWriter(path, first_id)
    for n in N_LIST:
        for it in (2, 3, 4):
            tr = trials if it == 4 else trials // 4
            add_cfg_block(w, rng, n, (3, 1, it), tr, tr, stalled_boundary=(it == 4))
        # arrival order matters for the renormalisation: ascending (most renorms) / descending (none)
        for t in range(40):
            v = ref.random_vector(rng, n, ("uniform", "attn")[t & 1])
            w.add("sorted_asc", np.sort(v), 3, 1, 4, STALL_PATTERN[t % 16])
            w.add("sorted_desc", np.sort(v)[::-1].copy(), 3, 1, 4, 0)
        # sums above 2^24 (N = 256: all fractions 7/8) exercise the extended LOD range k = 9
        for q in (7, -1, 127, -121, 63):
            w.add("all_frac7", np.full(n, q, dtype=np.int64), 3, 1, 4, 0)
    for n in (1, 2, 3, 13, 100, 255):
        for t in range(6):
            w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), 3, 1, 4, (0, 3)[t & 1])
    # the two-pass routes must still work on the EN_ONLINE build, also interleaved frame by frame
    cfgs = CFGS + [(3, 1, 4), (3, 1, 3), (3, 1, 4)]
    lens = [8, 16, 64, 128, 256, 11, 77]
    for t in range(trials):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = cfgs[int(rng.integers(0, len(cfgs)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        w.add("mixed_" + dist, ref.random_vector(rng, n, dist), *cfg, flags=int(rng.integers(0, 4)))
    w.close()
    return w.count


def gen_mask_group(path, trials, first_id):
    """P1-3 attention-mask datapath (DUT built with EN_MASK=1, EN_ONLINE=1).

    掩码语义：tuser=1 有效、0 屏蔽；屏蔽元素不参与 max/sum、输出 0；全屏蔽行输出全 0。
    期望值由 golden_mask.mask_trace 生成（有效子序列交给 golden_model / golden_ext）。
    """
    rng = np.random.default_rng([BASE_SEED, 4444])
    w = StimWriter(path, first_id)
    cfgs = [(0, 3, 4), (0, 2, 4), (1, 1, 4), (3, 1, 4)]
    for n in N_LIST:
        for cfg in cfgs:
            v = ref.random_vector(rng, n, "attn")
            w.add("mask_allvalid", v, *cfg, mask=np.ones(n, dtype=np.int64))
            for t in range(trials):
                v = ref.random_vector(rng, n, ("uniform", "attn")[t & 1])
                p = (0.2, 0.5, 0.9)[t % 3]
                m = (rng.random(n) < p).astype(np.int64)
                w.add("mask_rand", v, *cfg, mask=m, flags=STALL_PATTERN[t % 16])
            v = ref.random_vector(rng, n, "attn")
            m = np.ones(n, dtype=np.int64); m[0] = 0
            w.add("mask_first", v, *cfg, mask=m)
            m = np.ones(n, dtype=np.int64); m[-1] = 0
            w.add("mask_last", v, *cfg, mask=m)
            w.add("mask_suffix", v, *cfg, mask=(np.arange(n) < n // 2).astype(np.int64))
            w.add("mask_alt", v, *cfg, mask=(np.arange(n) % 2).astype(np.int64))
            m = np.zeros(n, dtype=np.int64); m[n // 2] = 1
            w.add("mask_single", v, *cfg, mask=m)
            w.add("mask_allmasked", v, *cfg, mask=np.zeros(n, dtype=np.int64))
            for name, bv in ref.boundary_vectors(n):
                w.add("mask_" + name, bv, *cfg, mask=(rng.random(n) < 0.7).astype(np.int64))
            for name, bv in ref.adversarial_for_n(n):
                w.add("mask_" + name, bv, *cfg, mask=(rng.random(n) < 0.7).astype(np.int64))
    for n in (1, 2, 3, 13, 100, 236, 255):
        for cfg in ((0, 3, 4), (3, 1, 4)):
            v = ref.random_vector(rng, n, "uniform")
            w.add("mask_len%d" % n, v, *cfg, mask=(rng.random(n) < 0.6).astype(np.int64))
            w.add("mask_len%d_all" % n, v, *cfg, mask=np.zeros(n, dtype=np.int64))
    w.close()
    return w.count


def gen_seed_group(path, trials, first_id):
    """P1-4 SEED_LUT reciprocal (DUT built with SEED_LUT=1, EN_ONLINE=1).

    尾数种子表把 NR 从 4 轮降到 1~2 轮；期望值由 golden_seed（独立参照）生成，
    与主设计 golden_model.recip_int 不同种子，故单独成组，不与默认 bit-exact 组混用。
    """
    rng = np.random.default_rng([BASE_SEED, 5555])
    w = StimWriter(path, first_id)
    cfgs = [(0, 3, 1), (0, 3, 2), (0, 3, 4), (1, 1, 2), (3, 1, 1), (3, 1, 2), (3, 1, 4)]
    for n in N_LIST:
        for cfg in cfgs:
            tr = trials if cfg[2] == 2 else trials // 4
            for name, v in ref.boundary_vectors(n):
                w.add("seed_" + name, v, *cfg, seedlut=True)
            for name, v in ref.adversarial_for_n(n):
                w.add("seed_" + name, v, *cfg, seedlut=True)
            for t in range(tr):
                w.add("seed_uniform", ref.random_vector(rng, n, "uniform"), *cfg, seedlut=True, flags=STALL_PATTERN[t % 16])
                w.add("seed_attn", ref.random_vector(rng, n, "attn"), *cfg, seedlut=True, flags=STALL_PATTERN[(t + 8) % 16])
    w.close()
    return w.count


def gen_exp_unit(path):
    """Exhaustive operand sweep for the two exp units."""
    cnt = 0
    with open(path, "w", encoding="ascii", newline="\n") as f:
        nn = np.arange(0, 4097, dtype=np.int64)
        for hc in range(4):
            e = gm.exp_pla_int(-nn, *ref.coeffs(hc))
            for n, v in zip(nn, e):
                f.write("0 %d %d 0 %d\n" % (hc, n, v))
                cnt += 1
            for n in (0, 1, 31, 32, 2048, 4095, 4096):          # forced zero (clamp flag)
                f.write("0 %d %d 1 0\n" % (hc, n))
                cnt += 1
            if hc == 3:
                e = gm.exp_iexp_int(-nn)
                for n, v in zip(nn, e):
                    f.write("1 %d %d 0 %d\n" % (hc, n, v))
                    cnt += 1
                for n in (0, 1, 176, 177, 2048, 4095, 4096):
                    f.write("1 %d %d 1 0\n" % (hc, n))
                    cnt += 1
    return cnt


def gen_recip_unit(path, n_random=3000):
    rng = np.random.default_rng([BASE_SEED, 4242])
    accs = {0, 1, 2, 255, 32768, 65535, 65536, 65537, 65538, (1 << 24) - 1, 1 << 24}
    for k in range(17, 25):
        for d in (-2, -1, 0, 1, 2):
            v = (1 << k) + d
            if v <= (1 << 24):
                accs.add(v)
    for n in (8, 64, 128, 256):
        accs.add(n * 65536)
        accs.add(n * 65536 - 1)
    accs |= {(1 << 24) + 1, (1 << 24) + 65536, 3 << 23, (1 << 25) - 2, (1 << 25) - 1}   # online route: up to 2^25-1
    accs = sorted(accs) + [int(v) for v in rng.integers(65536, (1 << 24) + 1, n_random)]
    accs += [int(v) for v in rng.integers((1 << 24) + 1, 1 << 25, n_random // 10)]
    # log-uniform samples so that small sums (N=8) are well represented
    accs += [int(round(2 ** v)) for v in rng.uniform(16, 24, n_random)]
    cnt = 0
    with open(path, "w", encoding="ascii", newline="\n") as f:
        for i, acc in enumerate(accs):
            its = (0, 1, 2, 3, 4, 5, 7) if i < 80 else ((2, 3, 4)[i % 3], 4)
            for it in its:
                a = max(acc, 65536)
                r = int(gm.recip_int(np.array([a]), iters=it)[0])
                f.write("%d %d %d %d\n" % (acc, it, r, 1 if acc < 65536 else 0))
                cnt += 1
    return cnt


def parse_stim(path):
    """Read back a top-level stimulus file -> list of dict (used by the analysis)."""
    recs = []
    with open(path, "r", encoding="ascii") as f:
        while True:
            h = f.readline()
            if not h:
                break
            h = h.split()
            if not h:
                continue
            x = [int(t, 16) for t in f.readline().split()]
            y = [int(t, 16) for t in f.readline().split()]
            x = np.array([v - 256 if v > 127 else v for v in x], dtype=np.int64)
            flags = int(h[6])
            mask = None
            if flags & 8:
                mask = np.array([int(t, 16) for t in f.readline().split()], dtype=np.int64)
            recs.append(dict(id=int(h[0]), cfgn=int(h[1]), len=int(h[2]), mode=int(h[3]), hcode=int(h[4]),
                             iters=int(h[5]), flags=flags, acc=int(h[7]), r=int(h[8]), sat=int(h[9]),
                             x=x, exp=np.array(y, dtype=np.int64), mask=mask))
    return recs
