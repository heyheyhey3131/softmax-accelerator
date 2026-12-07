#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_vectors.py —— 由 golden_model.py / golden_ext.py / golden_v2.py 生成回归激励与期望输出。

顶层 TB 记录格式（见 tb/tb_softmax_top.v）：
    id cfgN len mode hcode iters flags exp_acc exp_r exp_sat
    <len 个输入字节(hex)>
    <len 个期望输出字节(hex)>
注意：硬件 cfg_mode 为 2-bit（0=PLA, 1=i-exp, 2=Direct LUT, 3=online）；
meta.csv 额外记录逻辑 mode（4=online_nat）与 seed_lut（0/1），供 Python 独立复核与分组统计。
EN_TOP1=1 构建的期望输出取自 golden_top1.py（top1=1），meta.csv 同时记录被并列裁决改动的
元素数 t1_nfix 与裁决模式 t1_umode（1=抬高最大项，0=压低并列项/无改动）。
"""
import os

import numpy as np

from common import SIM_DIR  # noqa: F401
import golden_model as gm
import golden_top1 as gt1
import golden_v2 as g2
import softmax_ref as ref

BASE_SEED = 20261201
N_LIST = [8, 64, 128, 256]
V2_N_LIST = [8, 49, 64, 128, 256]
CFGS = [(0, h, it) for h in range(4) for it in (2, 3, 4)] + [(1, 1, it) for it in (2, 3, 4)]
DEFAULT_CFG = (0, 3, 4)   # v2 baseline PLA acceptance point: h=0.125, iters=4
STALL_PATTERN = [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 3]


class StimWriter:
    def __init__(self, path, first_id=0):
        self.path = path
        self.f = open(path, "w", encoding="ascii", newline="\n")
        self.m = open(os.path.splitext(path)[0] + ".meta.csv", "w", encoding="ascii", newline="\n")
        self.m.write("id,kind,len,cfgn,mode,hcode,iters,flags,seed_lut,top1,t1_nfix,t1_umode\n")
        self.next_id = first_id
        self.count = 0

    def add(self, kind, vec, mode, hcode, iters, flags=0, cfgn=None, use_seed_lut=False, mask=None, top1=False):
        vec = np.asarray(vec, dtype=np.int64)
        n = len(vec)
        if cfgn is None:
            cfgn = n
        m_arr = None
        if mask is not None:
            m_arr = np.asarray(mask, dtype=np.int64)
            flags = int(flags) | 8
        if top1:
            t = gt1.top1_trace(vec, mode, hcode, iters, use_seed_lut=use_seed_lut, mask=m_arr)
        elif m_arr is not None:
            t = ref.masked_trace(vec, m_arr, mode=mode, hcode=hcode, iters=iters, use_seed_lut=use_seed_lut)
        else:
            t = ref.softmax_trace(vec, mode, hcode, iters, use_seed_lut=use_seed_lut)
        hw_mode = 3 if mode == ref.MODE_ONLINE_NAT else mode
        self.f.write("%d %d %d %d %d %d %d %d %d %d\n" %
                     (self.next_id, cfgn, n, hw_mode, hcode, iters, flags, t["acc"], t["r"], t["sat"]))
        self.f.write(" ".join("%02x" % (int(v) & 0xFF) for v in vec) + "\n")
        self.f.write(" ".join("%02x" % int(v) for v in t["out"]) + "\n")
        if m_arr is not None:
            self.f.write(" ".join("%02x" % (1 if int(v) else 0) for v in m_arr) + "\n")
        self.m.write("%d,%s,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d\n" %
                     (self.next_id, kind, n, cfgn, mode, hcode, iters, flags, 1 if use_seed_lut else 0,
                      1 if top1 else 0, t["n_fix"] if top1 else 0, t["u_mode"] if top1 else 0))
        self.next_id += 1
        self.count += 1

    def close(self):
        self.f.close()
        self.m.close()


def add_cfg_block(w, rng, n, cfg, n_uniform, n_attn, stalled_boundary=False, use_seed_lut=False, top1=False):
    mode, hcode, iters = cfg
    for name, v in ref.boundary_vectors(n):
        w.add(name, v, mode, hcode, iters, 0, use_seed_lut=use_seed_lut, top1=top1)
    if stalled_boundary:
        for name, v in ref.boundary_vectors(n):
            w.add(name, v, mode, hcode, iters, 3, use_seed_lut=use_seed_lut, top1=top1)
    for t in range(n_uniform):
        w.add("uniform", ref.random_vector(rng, n, "uniform"), mode, hcode, iters, STALL_PATTERN[t % 16],
              use_seed_lut=use_seed_lut, top1=top1)
    for t in range(n_attn):
        w.add("attn", ref.random_vector(rng, n, "attn"), mode, hcode, iters, STALL_PATTERN[(t + 8) % 16],
              use_seed_lut=use_seed_lut, top1=top1)


def gen_main_group(path, n, trials_default, trials_other, first_id):
    """All 15 legacy configurations for one vector length."""
    rng = np.random.default_rng([BASE_SEED, n])
    w = StimWriter(path, first_id)
    for cfg in CFGS:
        tr = trials_default if cfg == DEFAULT_CFG else trials_other
        add_cfg_block(w, rng, n, cfg, tr, tr, stalled_boundary=(cfg == DEFAULT_CFG or cfg == (1, 1, 4)))
    w.close()
    return w.count


def gen_misc_group(path, n_mixed, first_id):
    """Odd lengths (incl. N=49), directed adversarial counterexamples, tlast variants, cfg_N clamp, runtime reconfig."""
    rng = np.random.default_rng([BASE_SEED, 9999])
    w = StimWriter(path, first_id)
    # Directed adversarial counterexamples under both h=0.25 and h=0.125
    for name, v in g2.adversarial_vectors():
        w.add(name, v, 0, 2, 4, 0)
        w.add(name, v, 0, 3, 4, 0)
        w.add(name, v, 0, 3, 4, 3)
    for n in (1, 2, 3, 5, 7, 9, 13, 31, 49, 100, 129, 200, 255):
        for cfg in (DEFAULT_CFG, (0, 2, 4), (1, 1, 4)):
            for name, v in ref.boundary_vectors(n):
                w.add("len%d_%s" % (n, name), v, *cfg)
            for t in range(6):
                w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), *cfg, flags=(0, 3)[t & 1])
                w.add("len%d_attn" % n, ref.random_vector(rng, n, "attn"), *cfg, flags=(0, 1, 2)[t % 3])
    for n, cfgn in ((8, 256), (64, 128), (100, 256), (255, 256), (17, 64)):
        for t in range(4):
            w.add("early_tlast", ref.random_vector(rng, n, "attn"), *DEFAULT_CFG, flags=(0, 3)[t & 1], cfgn=cfgn)
    for n in (8, 64, 256):
        for t in range(4):
            w.add("no_tlast", ref.random_vector(rng, n, "uniform"), *DEFAULT_CFG, flags=4 | (0, 3)[t & 1])
    w.add("cfgn0", ref.random_vector(rng, 1, "uniform"), *DEFAULT_CFG, flags=0, cfgn=0)
    for cfgn in (257, 300, 512, 1023):
        w.add("cfgn_gt256", ref.random_vector(rng, 256, "attn"), *DEFAULT_CFG, flags=0, cfgn=cfgn)
    for it in (0, 1, 5, 6, 7):
        for n in (8, 128):
            for t in range(4):
                w.add("iters%d" % it, ref.random_vector(rng, n, ("uniform", "attn")[t & 1]), 0, 3, it)
                w.add("iters%d" % it, ref.random_vector(rng, n, ("uniform", "attn")[t & 1]), 1, 1, it)
    lens = [8, 16, 32, 49, 64, 128, 256, 11, 77, 150]
    for t in range(n_mixed):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = CFGS[int(rng.integers(0, len(CFGS)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        w.add("mixed_" + dist, ref.random_vector(rng, n, dist), *cfg, flags=int(rng.integers(0, 4)))
    w.close()
    return w.count


def gen_variant_group(path, fix_mode, fix_h, trials, first_id):
    """Reduced stimulus for a single-route legacy build (FIX_MODE / FIX_H)."""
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
    """Legacy base-2 online single-pass softmax (EN_ONLINE=1, cfg_mode=3)."""
    rng = np.random.default_rng([BASE_SEED, 3333])
    w = StimWriter(path, first_id)
    for n in N_LIST:
        for it in (2, 3, 4):
            tr = trials if it == 4 else trials // 4
            add_cfg_block(w, rng, n, (3, 1, it), tr, tr, stalled_boundary=(it == 4))
        for t in range(40):
            v = ref.random_vector(rng, n, ("uniform", "attn")[t & 1])
            w.add("sorted_asc", np.sort(v), 3, 1, 4, STALL_PATTERN[t % 16])
            w.add("sorted_desc", np.sort(v)[::-1].copy(), 3, 1, 4, 0)
        for q in (7, -1, 127, -121, 63):
            w.add("all_frac7", np.full(n, q, dtype=np.int64), 3, 1, 4, 0)
    for n in (1, 2, 3, 13, 100, 255):
        for t in range(6):
            w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), 3, 1, 4, (0, 3)[t & 1])
    cfgs = CFGS + [(3, 1, 4), (3, 1, 3), (3, 1, 4)]
    lens = [8, 16, 64, 128, 256, 11, 77]
    for t in range(trials):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = cfgs[int(rng.integers(0, len(cfgs)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        w.add("mixed_" + dist, ref.random_vector(rng, n, dist), *cfg, flags=int(rng.integers(0, 4)))
    w.close()
    return w.count


def gen_v2_direct_group(path, trials, first_id):
    """v2 Direct 95-entry LUT + 64x16b Seed-LUT NR (FIX_MODE=2, USE_SEED_LUT=1)."""
    rng = np.random.default_rng([BASE_SEED, 20261])
    w = StimWriter(path, first_id)
    # Cover every d in 0..94 explicitly
    for start_d in range(0, 96, 32):
        v = np.array([127] + [127 - min(d, 127) for d in range(start_d, min(start_d + 32, 128))], dtype=np.int64)
        w.add("dlut_cov", v, ref.MODE_DLUT, 3, 2, 0, use_seed_lut=True)
    # Directed adversarial counterexamples under both iters=1 and iters=2
    for name, v in g2.adversarial_vectors():
        w.add(name, v, ref.MODE_DLUT, 3, 1, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_DLUT, 3, 2, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_DLUT, 3, 2, 3, use_seed_lut=True)
    for n in V2_N_LIST:
        for it in (1, 2, 3):
            tr = trials if it == 2 else (max(20, trials // 2) if it == 1 else max(10, trials // 6))
            add_cfg_block(w, rng, n, (ref.MODE_DLUT, 3, it), tr, tr,
                          stalled_boundary=(it in (1, 2)), use_seed_lut=True)
    for n in (1, 2, 3, 13, 100, 236, 255):
        for t in range(6):
            w.add("len%d_attn" % n, ref.random_vector(rng, n, "attn"), ref.MODE_DLUT, 3, (1, 2)[t & 1],
                  (0, 3)[t & 1], use_seed_lut=True)
    w.close()
    return w.count


def gen_v2_online_nat_group(path, trials, first_id):
    """v2 Natural-Base Single-Pass Online + 64x16b Seed-LUT NR (FIX_MODE=3, EN_ONLINE=2, USE_SEED_LUT=1)."""
    rng = np.random.default_rng([BASE_SEED, 20262])
    w = StimWriter(path, first_id)
    # Directed adversarial counterexamples under both iters=1 and iters=2
    for name, v in g2.adversarial_vectors():
        w.add(name, v, ref.MODE_ONLINE_NAT, 3, 1, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_ONLINE_NAT, 3, 2, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_ONLINE_NAT, 3, 2, 3, use_seed_lut=True)
    for n in V2_N_LIST:
        for it in (1, 2, 3):
            tr = trials if it == 2 else (max(20, trials // 2) if it == 1 else max(10, trials // 6))
            add_cfg_block(w, rng, n, (ref.MODE_ONLINE_NAT, 3, it), tr, tr,
                          stalled_boundary=(it in (1, 2)), use_seed_lut=True)
        for t in range(40):
            v = ref.random_vector(rng, n, ("uniform", "attn")[t & 1])
            w.add("sorted_asc", np.sort(v), ref.MODE_ONLINE_NAT, 3, (1, 2)[t & 1], STALL_PATTERN[t % 16], use_seed_lut=True)
            w.add("sorted_desc", np.sort(v)[::-1].copy(), ref.MODE_ONLINE_NAT, 3, 2, 0, use_seed_lut=True)
    for n in (1, 2, 3, 13, 100, 236, 255):
        for t in range(6):
            w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), ref.MODE_ONLINE_NAT, 3, (1, 2)[t & 1],
                  (0, 3)[t & 1], use_seed_lut=True)
    w.close()
    return w.count


def gen_v2_full_group(path, trials, first_id):
    """v2 Multi-mode full build (EN_DIRECT_LUT=1, EN_ONLINE=2, USE_SEED_LUT=1): runtime switching across all 4 modes."""
    rng = np.random.default_rng([BASE_SEED, 20263])
    w = StimWriter(path, first_id)
    for name, v in g2.adversarial_vectors():
        w.add(name, v, ref.MODE_DLUT, 3, 1, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_DLUT, 3, 2, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_ONLINE_NAT, 3, 1, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_ONLINE_NAT, 3, 2, 0, use_seed_lut=True)
        w.add(name, v, ref.MODE_PLA, 3, 2, 0, use_seed_lut=True)
    cfgs = [
        (ref.MODE_PLA, 3, 2), (ref.MODE_PLA, 2, 2), (ref.MODE_IEXP, 1, 2),
        (ref.MODE_DLUT, 3, 1), (ref.MODE_DLUT, 3, 2),
        (ref.MODE_ONLINE_NAT, 3, 1), (ref.MODE_ONLINE_NAT, 3, 2),
    ]
    lens = [1, 8, 16, 49, 64, 128, 236, 256]
    for t in range(trials):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = cfgs[int(rng.integers(0, len(cfgs)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        v = ref.random_vector(rng, n, dist)
        if cfg[0] == ref.MODE_ONLINE_NAT and (t % 3 == 0):
            v = np.sort(v)
        w.add("mixed_" + dist, v, *cfg, flags=int(rng.integers(0, 4)), use_seed_lut=True)
    w.close()
    return w.count


def gen_v2_mask_group(path, trials, first_id):
    """Attention Mask full datapath verification (EN_MASK=1) across ALL 4 modes (PLA, i-exp, Direct LUT, Online Nat)."""
    rng = np.random.default_rng([BASE_SEED, 20264])
    w = StimWriter(path, first_id)
    cfgs = [
        (ref.MODE_PLA, 3, 2),
        (ref.MODE_IEXP, 1, 2),
        (ref.MODE_DLUT, 3, 1),
        (ref.MODE_DLUT, 3, 2),
        (ref.MODE_ONLINE_NAT, 3, 1),
        (ref.MODE_ONLINE_NAT, 3, 2),
    ]
    n_rand = max(12, trials // 6)
    for cfg in cfgs:
        mode, hc, it = cfg
        for n in V2_N_LIST:
            # 1. All-valid (must equal unmasked golden)
            v = ref.random_vector(rng, n, "attn")
            w.add("mask_allvalid", v, mode, hc, it, 0, use_seed_lut=True, mask=np.ones(n, dtype=np.int64))
            # 2. All-masked (must trigger acc=0, prot=1, all-zero output)
            w.add("mask_allzero", ref.random_vector(rng, n, "uniform"), mode, hc, it, 0,
                  use_seed_lut=True, mask=np.zeros(n, dtype=np.int64))
            # 3. Masked elements strictly larger than valid max (tests x_masked > x_max_valid wrap safety!)
            v_hi = np.full(n, -80, dtype=np.int64)
            m_hi = np.ones(n, dtype=np.int64)
            v_hi[0] = 127; m_hi[0] = 0
            v_hi[-1] = 120; m_hi[-1] = 0
            if n >= 4:
                v_hi[n // 2] = 100; m_hi[n // 2] = 0
            w.add("mask_hi_masked", v_hi, mode, hc, it, 0, use_seed_lut=True, mask=m_hi)
            # 4. Causal suffix mask, first-only, last-only, alternating
            for k_cut in (1, max(1, n // 2), max(1, n - 1)):
                mc = np.zeros(n, dtype=np.int64); mc[:k_cut] = 1
                w.add("mask_causal", ref.random_vector(rng, n, "attn"), mode, hc, it, 0, use_seed_lut=True, mask=mc)
            m_first0 = np.ones(n, dtype=np.int64); m_first0[0] = 0
            w.add("mask_first0", ref.random_vector(rng, n, "uniform"), mode, hc, it, 3, use_seed_lut=True, mask=m_first0)
            m_last1 = np.zeros(n, dtype=np.int64); m_last1[-1] = 1
            w.add("mask_single_last", ref.random_vector(rng, n, "uniform"), mode, hc, it, 0, use_seed_lut=True, mask=m_last1)
            m_alt = np.array([(i & 1) for i in range(n)], dtype=np.int64)
            w.add("mask_alt", ref.random_vector(rng, n, "attn"), mode, hc, it, 0, use_seed_lut=True, mask=m_alt)
            # 5. Random densities 0.2 / 0.5 / 0.9 + random backpressure
            for t in range(n_rand):
                p_valid = (0.2, 0.5, 0.9)[t % 3]
                mr = (rng.random(n) < p_valid).astype(np.int64)
                dist = ("uniform", "attn")[t & 1]
                v = ref.random_vector(rng, n, dist)
                if mode == ref.MODE_ONLINE_NAT and (t % 4 == 0):
                    v = np.sort(v)
                w.add("mask_rand_" + dist, v, mode, hc, it, STALL_PATTERN[t % 16], use_seed_lut=True, mask=mr)
        # Odd lengths all-masked + partial masked
        for n in (1, 2, 13, 236, 255):
            w.add("mask_odd_allzero", ref.random_vector(rng, n, "uniform"), mode, hc, it, 0,
                  use_seed_lut=True, mask=np.zeros(n, dtype=np.int64))
            mr = (rng.random(n) < 0.5).astype(np.int64)
            w.add("mask_odd_rand", ref.random_vector(rng, n, "attn"), mode, hc, it, 3,
                  use_seed_lut=True, mask=mr)
    # Directed adversarial vectors with masks
    for name, v in g2.adversarial_vectors():
        n = len(v)
        m_half = np.ones(n, dtype=np.int64); m_half[n // 2:] = 0
        for mode in (ref.MODE_DLUT, ref.MODE_ONLINE_NAT):
            w.add("mask_" + name, v, mode, 3, 2, 0, use_seed_lut=True, mask=m_half)
    w.close()
    return w.count


# ----------------------------------------------------------------------------- strict top-1 (EN_TOP1=1)
def add_top1_adversarial(w, mode, hcode, iters_list, use_seed_lut):
    """Tie-collapse rows of golden_top1 + the v2 adversarial rows, every NR setting, once with stalls."""
    for name, v in gt1.top1_adversarial_vectors() + g2.adversarial_vectors():
        for it in iters_list:
            w.add(name, v, mode, hcode, it, 0, use_seed_lut=use_seed_lut, top1=True)
        w.add(name, v, mode, hcode, iters_list[-1], 3, use_seed_lut=use_seed_lut, top1=True)


def add_near_tie(w, rng, n, cfg, count, use_seed_lut, kind="neartie"):
    mode, hcode, iters = cfg
    for t in range(count):
        v = gt1.near_tie_vector(rng, n, 1 + t % 3)
        if t % 8 == 5:
            v = np.sort(v)                      # maximum arrives last
        w.add(kind, v, mode, hcode, iters, STALL_PATTERN[t % 16], use_seed_lut=use_seed_lut, top1=True)


def gen_top1_route_group(path, mode, seed_id, trials, first_id):
    """EN_TOP1=1 on a single-route v2 build (Direct LUT or natural-base online, seed-LUT NR)."""
    rng = np.random.default_rng([BASE_SEED, seed_id])
    w = StimWriter(path, first_id)
    add_top1_adversarial(w, mode, 3, (1, 2), True)
    for n in V2_N_LIST:
        for it in (1, 2):
            tr = trials if it == 2 else max(20, trials // 2)
            add_cfg_block(w, rng, n, (mode, 3, it), tr, tr, stalled_boundary=True, use_seed_lut=True, top1=True)
            add_near_tie(w, rng, n, (mode, 3, it), tr, True)
    for n in (1, 2, 3, 13, 100, 152, 236, 255):
        for t in range(8):
            w.add("len%d_neartie" % n, gt1.near_tie_vector(rng, n, 1 + t % 3), mode, 3, (1, 2)[t & 1],
                  (0, 3)[t & 1], use_seed_lut=True, top1=True)
    w.close()
    return w.count


def gen_top1_direct_group(path, trials, first_id):
    return gen_top1_route_group(path, ref.MODE_DLUT, 20271, trials, first_id)


def gen_top1_online_nat_group(path, trials, first_id):
    return gen_top1_route_group(path, ref.MODE_ONLINE_NAT, 20272, trials, first_id)


def gen_top1_full_mask_group(path, trials, first_id):
    """EN_TOP1=1 on the v2 four-mode build with Attention Mask: runtime mode switching, masks that hide
    the overall maximum, masked elements in front of the valid maximum, all-masked rows."""
    rng = np.random.default_rng([BASE_SEED, 20273])
    w = StimWriter(path, first_id)
    cfgs = [(ref.MODE_PLA, 3, 2), (ref.MODE_IEXP, 1, 2), (ref.MODE_DLUT, 3, 1), (ref.MODE_DLUT, 3, 2),
            (ref.MODE_ONLINE_NAT, 3, 1), (ref.MODE_ONLINE_NAT, 3, 2)]
    for name, v in gt1.top1_adversarial_vectors():
        n = len(v)
        for mode, hc, it in ((ref.MODE_PLA, 3, 2), (ref.MODE_IEXP, 1, 2), (ref.MODE_DLUT, 3, 2),
                             (ref.MODE_ONLINE_NAT, 3, 2)):
            w.add(name, v, mode, hc, it, 0, use_seed_lut=True, top1=True)
        m_hide = np.ones(n, dtype=np.int64); m_hide[int(np.argmax(v))] = 0      # hide the first maximum
        m_alt = np.array([(i % 3) != 1 for i in range(n)], dtype=np.int64)
        for mode in (ref.MODE_DLUT, ref.MODE_ONLINE_NAT):
            w.add("mask_" + name, v, mode, 3, 2, 0, use_seed_lut=True, mask=m_hide, top1=True)
            w.add("mask_" + name, v, mode, 3, 2, 3, use_seed_lut=True, mask=m_alt, top1=True)
    n_rand = max(12, trials // 4)
    for cfg in cfgs:
        mode, hc, it = cfg
        for n in V2_N_LIST:
            w.add("mask_allzero", gt1.near_tie_vector(rng, n, 2), mode, hc, it, 0, use_seed_lut=True,
                  mask=np.zeros(n, dtype=np.int64), top1=True)
            v_hi = gt1.near_tie_vector(rng, n, 1)
            m_hi = np.ones(n, dtype=np.int64)
            v_hi[0] = 127; m_hi[0] = 0                  # masked value above every valid element
            w.add("mask_hi_masked", v_hi, mode, hc, it, 0, use_seed_lut=True, mask=m_hi, top1=True)
            for t in range(n_rand):
                p_valid = (0.3, 0.6, 0.95)[t % 3]
                mr = (rng.random(n) < p_valid).astype(np.int64)
                if t % 2:
                    v = gt1.near_tie_vector(rng, n, 1 + t % 3)
                    kind = "mask_neartie"
                else:
                    v = ref.random_vector(rng, n, ("uniform", "attn")[(t // 2) & 1])
                    kind = "mask_rand"
                w.add(kind, v, mode, hc, it, STALL_PATTERN[t % 16], use_seed_lut=True, mask=mr, top1=True)
            add_near_tie(w, rng, n, cfg, n_rand, True)
    lens = [1, 8, 16, 49, 64, 128, 152, 236, 256]
    for t in range(trials):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = cfgs[int(rng.integers(0, len(cfgs)))]
        v = gt1.near_tie_vector(rng, n, int(rng.integers(1, 4))) if t % 2 else ref.random_vector(rng, n, "attn")
        w.add("mixed_neartie" if t % 2 else "mixed_attn", v, *cfg, flags=int(rng.integers(0, 4)),
              use_seed_lut=True, top1=True)
    w.close()
    return w.count


def gen_top1_legacy_group(path, trials, first_id):
    """EN_TOP1=1 on the legacy build (PLA all h + i-exp + base-2 online, LOD NR incl. iters = 0..7):
    strict top-1 must hold for every exp route and for any reciprocal accuracy."""
    rng = np.random.default_rng([BASE_SEED, 20274])
    w = StimWriter(path, first_id)
    for name, v in gt1.top1_adversarial_vectors() + g2.adversarial_vectors():
        for cfg in ((0, 3, 4), (0, 2, 4), (0, 1, 4), (0, 0, 4), (1, 1, 4), (3, 1, 4)):
            w.add(name, v, *cfg, flags=0, top1=True)
        w.add(name, v, 0, 3, 4, 3, top1=True)
    for n in N_LIST:
        add_cfg_block(w, rng, n, DEFAULT_CFG, trials, trials, stalled_boundary=True, top1=True)
        add_near_tie(w, rng, n, DEFAULT_CFG, trials, False)
        for cfg in ((0, 2, 4), (0, 1, 4), (0, 0, 4), (1, 1, 4), (3, 1, 4), (0, 3, 3), (0, 3, 2)):
            add_cfg_block(w, rng, n, cfg, trials // 8, trials // 8, top1=True)
            add_near_tie(w, rng, n, cfg, trials // 4, False)
        for it in (0, 1, 5, 6, 7):
            for mode, hc in ((0, 3), (1, 1), (3, 1)):
                add_near_tie(w, rng, n, (mode, hc, it), max(4, trials // 40), False, kind="neartie_iters%d" % it)
    w.close()
    return w.count


def gen_top1_unit(path, frames=4000):
    """Unit stimulus for softmax_requant + softmax_top1 on arbitrary products (not only softmax rows).
    Record: n m_idx en / n products (hex, 50 bit) / n expected codes (hex)."""
    rng = np.random.default_rng([BASE_SEED, 4310])
    cnt = 0
    with open(path, "w", encoding="ascii", newline="\n") as f:
        for t in range(frames):
            n = int(rng.integers(1, 257)) if t % 5 == 0 else int(rng.integers(1, 24))
            style = t % 4
            if style == 0:                       # arbitrary, non-monotonic codes
                p = rng.integers(0, 1 << int(rng.integers(30, 42)), n)
            elif style == 1:                     # codes crowded around one small level
                k = int(rng.integers(0, 12))
                p = (k << 32) + rng.integers(0, 3 << 32, n)
            elif style == 2:                     # softmax-like: e_q * r + 2^31
                e = np.sort(rng.integers(0, 131072, n))
                p = gt1.products(e[rng.permutation(n)], int(rng.integers(1, (1 << 24) + 1)))
            else:                                # saturation and the 255 / 256 boundary
                p = (int(rng.integers(250, 260)) << 32) + rng.integers(-(1 << 33), 1 << 33, n)
            p = np.asarray(p, dtype=np.int64)
            m_idx = int(rng.integers(0, n))
            if style in (1, 2) and t % 3:        # make m the true maximum, as in the datapath
                m_idx = int(np.argmax(p))
            en = 0 if t % 17 == 3 else 1
            out, _ = gt1.top1_fix_p(p, m_idx if en else None)
            f.write("%d %d %d\n" % (n, m_idx, en))
            f.write(" ".join("%013x" % int(v) for v in p) + "\n")
            f.write(" ".join("%02x" % int(v) for v in out) + "\n")
            cnt += 1
    return cnt


def gen_exp_unit(path):
    """Exhaustive operand sweep for PLA, i-exp, and Direct 95-entry LUT."""
    cnt = 0
    with open(path, "w", encoding="ascii", newline="\n") as f:
        nn = np.arange(0, 4097, dtype=np.int64)
        for hc in range(4):
            e = gm.exp_pla_int(-nn, *ref.coeffs(hc))
            for n, v in zip(nn, e):
                f.write("0 %d %d 0 %d\n" % (hc, n, v))
                cnt += 1
            for n in (0, 1, 31, 32, 2048, 4095, 4096):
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
        # Direct 95-entry LUT: exhaustive over all 256 INT8 differences d = 0..255 + zero_i mask checks
        ds = np.arange(0, 256, dtype=np.int64)
        ed = g2.exp_direct_lut_int(ds)
        for d, v in zip(ds, ed):
            f.write("2 0 %d 0 %d\n" % (d, v))
            cnt += 1
        for d in (0, 1, 47, 94, 95, 255):
            f.write("2 0 %d 1 0\n" % d)
            cnt += 1
    return cnt


def gen_recip_unit(path, n_random=3000, use_seed_lut=False):
    rng = np.random.default_rng([BASE_SEED, 4243 if use_seed_lut else 4242])
    accs = {0, 1, 2, 255, 32768, 65535, 65536, 65537, 65538, (1 << 24) - 1, 1 << 24}
    for p in range(16, 25):
        for seg in range(64):
            base = (1 << p) + (seg << (p - 6))
            for d in (-2, -1, 0, 1, 2):
                v = base + d
                if 65536 <= v < (1 << 25):
                    accs.add(v)
    for n in (8, 49, 64, 128, 256):
        accs.add(n * 65536)
        accs.add(n * 65536 - 1)
    accs |= {(1 << 24) + 1, (1 << 24) + 65536, 3 << 23, (1 << 25) - 2, (1 << 25) - 1}
    accs = sorted(accs) + [int(v) for v in rng.integers(65536, (1 << 24) + 1, n_random)]
    accs += [int(v) for v in rng.integers((1 << 24) + 1, 1 << 25, n_random // 10)]
    accs += [int(round(2 ** v)) for v in rng.uniform(16, 24, n_random)]
    cnt = 0
    with open(path, "w", encoding="ascii", newline="\n") as f:
        for i, acc in enumerate(accs):
            if use_seed_lut:
                its = (0, 1, 2, 3, 4) if i < 120 else (1, 2)
            else:
                its = (0, 1, 2, 3, 4, 5, 7) if i < 80 else ((2, 3, 4)[i % 3], 4)
            for it in its:
                a = max(acc, 65536)
                r = g2.recip_seed_scalar(a, it) if use_seed_lut else int(gm.recip_int(np.array([a]), iters=it)[0])
                f.write("%d %d %d %d\n" % (acc, it, r, 1 if acc < 65536 else 0))
                cnt += 1
    return cnt


def parse_stim(path):
    """Read back a top-level stimulus file -> list of dict."""
    recs = []
    with open(path, "r", encoding="ascii") as f:
        while True:
            h = f.readline()
            if not h:
                break
            h = h.split()
            if not h:
                continue
            flags = int(h[6])
            x = [int(t, 16) for t in f.readline().split()]
            y = [int(t, 16) for t in f.readline().split()]
            m = [int(t, 16) for t in f.readline().split()] if (flags & 8) else None
            x = np.array([v - 256 if v > 127 else v for v in x], dtype=np.int64)
            recs.append(dict(id=int(h[0]), cfgn=int(h[1]), len=int(h[2]), mode=int(h[3]), hcode=int(h[4]),
                             iters=int(h[5]), flags=flags, acc=int(h[7]), r=int(h[8]), sat=int(h[9]),
                             x=x, exp=np.array(y, dtype=np.int64),
                             mask=(np.array(m, dtype=np.int64) if m is not None else None)))
    return recs
