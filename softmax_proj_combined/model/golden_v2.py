#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
golden_v2.py —— v2 架构升级的定点参考模型（不修改原 model/golden_model.py）。

包含三项硬件协同升级的逐位整数规格（对应 RTL 实测与回归）：
  1) exp_direct_lut_int(d)   : 95 项直查 Exp LUT（d=0..94，d>=95 置 0，0 DSP）
     与 golden_model.exp_pla_int(h=0.125) 在全部 256 个 INT8 差值上 0 误差逐位一致。
  2) recip_seed_int(acc, it) : 64 项右端点向下取整至 256 倍数的种子表 + 1~2 步 Newton-Raphson
     对 s_q ∈ [2^16, 2^25-1] 全部 33,488,896 个分母无无符号下溢、无 r>2^24 溢出；
     因 sh ∈ [0,8] 且 seed 为 256 倍数，seed-1 低 8 位恒为 8'hFF，ROM 仅需 64×16 bit，
     硬件直接 ({seed_hi, 8'hFF} >> sh) 得到 rm0 = r0 - 1（零 24-bit 减法器、省去 R_SEED 拍）。
     iters=1（12 拍）最坏相对误差 2.521e-4（0.065 LSB）；
     iters=2（22 拍）最坏相对误差 3.046e-5，优于原 4 步 LOD（3.064e-5），全局舍入前误差 < 0.486 LSB。
  3) online_nat_trace(q, it) : 自然底单遍 Online Softmax，将 e^(q/8) 预拆为 2^k · M
     (1 <= M < 2，k ∈ [-24, +22]，6-bit 指数差最大 46，256×26-bit 单口 ROM 在 LOAD/OUT 复用)，
     直接对自然底 FP Softmax 保持 MAX <= 1 LSB，消除 base-2 替换的函数偏差。

另提供定向对抗向量集（adversarial_vectors）与全量数值自检入口。
"""
import math
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import golden_model as gm  # noqa: E402

# ------------------------------------------------------------------ 1. Direct 95-entry Exp LUT
EXP_LUT_LEN = 95
EXP_LUT = tuple(int(round(65536.0 * math.exp(-d / 8.0))) for d in range(EXP_LUT_LEN))
assert EXP_LUT[0] == 65536 and EXP_LUT[94] == 1
assert int(round(65536.0 * math.exp(-95 / 8.0))) == 0


def exp_direct_lut_int(d):
    """d = x_max - x (integer 0..255). Returns Q0.16 unsigned array/int (0..65536)."""
    arr = np.asarray(d, dtype=np.int64)
    lut = np.array(EXP_LUT + (0,) * (256 - EXP_LUT_LEN), dtype=np.int64)
    return lut[np.clip(arr, 0, 255)]


# ------------------------------------------------------------------ 2. 64-entry (64x16b) Recip Seed LUT + NR
# Right-endpoint floored seed over [1 + i/64, 1 + (i+1)/64], rounded DOWN to a multiple of 256 (=2^8):
#   raw[i]  = floor(2^24 / (1 + (i+1)/64)) = (64 * 2^24) // (65 + i)
#   seed[i] = (raw[i] // 256) * 256
# Because sh = floor(log2(s_q)) - 16 in [0, 8] and 2^sh | 256:
#   (seed[i] - 1) >> sh == (seed[i] >> sh) - 1 == r0 - 1  (no 24-bit decrementer, no R_SEED stage!)
# And low 8 bits of (seed[i] - 1) are constantly 0xFF, so RTL ROM stores only 64 x 16-bit seed_hi = (seed[i] - 1) >> 8.
_RAW_SEED64 = tuple((64 * (1 << 24)) // (65 + i) for i in range(64))
RECIP_SEED_LUT = tuple((v // 256) * 256 for v in _RAW_SEED64)
RECIP_SEED_M1_HI16 = tuple((v - 1) >> 8 for v in RECIP_SEED_LUT)
assert all(0 < v < (1 << 24) and (v & 0xFF) == 0 for v in RECIP_SEED_LUT)
assert all((((RECIP_SEED_M1_HI16[i] << 8) | 0xFF) >> sh) == ((RECIP_SEED_LUT[i] >> sh) - 1)
           for i in range(64) for sh in range(9))


def recip_seed_scalar(acc, iters=2):
    """Scalar bit-exact model of softmax_recip(USE_SEED_LUT=1)."""
    s_q = max(int(acc), 65536)
    p = s_q.bit_length() - 1                      # 16..24
    sh = p - 16                                   # 0..8
    idx = (s_q >> (p - 6)) & 63                   # top 6 frac bits
    r = RECIP_SEED_LUT[idx] >> sh                 # 1 <= r < 2^24
    for _ in range(iters):
        sr = (s_q * r) >> 16                      # Q0.24
        delta = (1 << 24) - sr                    # >= 0 guaranteed
        r = r + ((r * delta) >> 24)               # matches RTL rm <= rm + mul_p[47:24]
    return r


def recip_seed_vec(acc, iters=2):
    """Vectorized bit-exact model of softmax_recip(USE_SEED_LUT=1)."""
    s_q = np.maximum(np.asarray(acc, dtype=np.int64), 65536)
    p = np.zeros_like(s_q)
    for bit in range(16, 25):
        p = np.where((s_q >> bit) != 0, bit, p)
    sh = p - 16
    idx = (s_q >> (p - 6)) & 63
    lut = np.array(RECIP_SEED_LUT, dtype=np.int64)
    r = lut[idx] >> sh
    for _ in range(iters):
        sr = (s_q * r) >> 16
        delta = (1 << 24) - sr
        r = r + ((r * delta) >> 24)
    return r


# ------------------------------------------------------------------ 3. Natural-Base Online ROM
# For INT8 q in [-128, 127], x = q/8:
#   e^(q/8) = 2^((q/8)/ln2) = 2^k * M,  k = floor((q/8)/ln2) in [-24, 22], M in [1, 2)
# Stored by unsigned 8-bit index (q & 0xFF): (k_signed_6b, m20_21b) where m20[20] == 1 always.
NAT_G = 4


def _build_nat_rom():
    k_tbl = [0] * 256
    m20_tbl = [0] * 256
    for addr in range(256):
        q = addr - 256 if addr >= 128 else addr
        x_log2 = (q / 8.0) / math.log(2.0)
        k = int(math.floor(x_log2))
        m20 = int(round((2.0 ** (x_log2 - k)) * (1 << 20)))
        assert -24 <= k <= 22, "k out of 6-bit signed range: %d" % k
        assert (1 << 20) <= m20 < (1 << 21), "m20 out of [2^20, 2^21): %d" % m20
        k_tbl[addr] = k
        m20_tbl[addr] = m20
    return tuple(k_tbl), tuple(m20_tbl)


NAT_K_LUT, NAT_M20_LUT = _build_nat_rom()


def direct_lut_trace(q_in, iters=2, use_seed_lut=True):
    """Two-pass Direct 95-entry Exp LUT + (Seed-LUT or LOD) NR."""
    q_in = np.asarray(q_in, dtype=np.int64)
    d = q_in.max() - q_in
    e_q = exp_direct_lut_int(d)
    acc = int(e_q.sum())
    r = recip_seed_scalar(acc, iters) if use_seed_lut else int(gm.recip_int(np.array([acc]), iters=iters)[0])
    raw = (e_q * r + (1 << 31)) >> 32
    out = np.clip(raw, 0, 255).astype(np.int64)
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()), e_q=e_q)


def online_nat_trace(q_in, iters=2, use_seed_lut=True):
    """Natural-base single-pass online softmax; bit-exact with rtl/softmax_online_nat.v."""
    q_arr = np.asarray(q_in, dtype=np.int64)
    k_max = None
    s20 = 0
    renorms = 0
    max_up = 0
    for v in q_arr:
        addr = int(v) & 0xFF
        k = NAT_K_LUT[addr]
        m20 = NAT_M20_LUT[addr]
        if k_max is None:
            k_max = k
            s20 = m20
        elif k > k_max:
            up = k - k_max                        # 1..46 (6-bit unsigned)
            if up > max_up:
                max_up = up
            s20 = (0 if up >= 29 else (s20 >> up)) + m20
            k_max = k
            renorms += 1
        else:
            dn = k_max - k                        # 0..46 (6-bit unsigned)
            t = 0 if dn >= 21 else (m20 >> dn)
            s20 = s20 + t
    acc = s20 >> NAT_G
    r = recip_seed_scalar(acc, iters) if use_seed_lut else int(gm.recip_int(np.array([acc]), iters=iters)[0])
    e_list = []
    for v in q_arr:
        addr = int(v) & 0xFF
        kdiff = k_max - NAT_K_LUT[addr]           # 0..46
        if kdiff >= 17:
            e_list.append(0)
        else:
            e_list.append((NAT_M20_LUT[addr] >> NAT_G) >> kdiff)
    e_q = np.array(e_list, dtype=np.int64)
    raw = (e_q * r + (1 << 31)) >> 32
    out = np.clip(raw, 0, 255).astype(np.int64)
    return dict(out=out, acc=acc, r=r, sat=int((raw > 255).sum()),
                k_max=k_max, renorms=renorms, max_up=max_up, e_q=e_q)


# ------------------------------------------------------------------ 4. Directed adversarial vectors
def adversarial_vectors():
    """Legal INT8 vectors exposing h=0.25 errors, Q0.8 tie-collapse, Q0.8 row-sum upper bound, and 6-bit k_diff."""
    vs = []
    # 1) N=128: h=0.25 fails (1.0279 LSB), Direct LUT / h=0.125 passes (0.1179 LSB)
    v = np.full(128, -37, dtype=np.int64); v[0] = 0
    vs.append(("adv_n128_tail37", v))
    # 2) N=236: h=0.25 fails (1.2867 LSB), Direct LUT / h=0.125 passes (0.2867 LSB)
    v = np.full(236, -57, dtype=np.int64); v[0] = 0
    vs.append(("adv_n236_tail57", v))
    # 3) N=256: near-tie collapse (all outputs quantize to 1; strict argmax shifts, tie-aware holds)
    v = np.full(256, -1, dtype=np.int64); v[1] = 0
    vs.append(("adv_n256_tie_collapse", v))
    # 4) N=255: Q0.8 row-sum upper bound ([0*8, -28*247] -> out=[17*8, 1*247], sum=383/256=1.4961)
    v = np.array([0] * 8 + [-28] * 247, dtype=np.int64)
    vs.append(("adv_n255_sum_max", v))
    # 5) N=256: maximum 6-bit exponent difference k_max - k_min = 46 (ascending & descending)
    v = np.full(256, -128, dtype=np.int64); v[-1] = 127
    vs.append(("adv_n256_kdiff46_asc", v))
    v = np.full(256, -128, dtype=np.int64); v[0] = 127
    vs.append(("adv_n256_kdiff46_desc", v))
    # 6) N=256: maximum M_20 = 2,096,353 -> acc = 33,541,648 (near 2^25 ceiling)
    v = np.full(256, -61, dtype=np.int64)
    vs.append(("adv_n256_max_m20", v))
    # 7) N=256: ascending [0,-57*255] reversed so peak arrives LAST (worst online renorm)
    v = np.full(256, -57, dtype=np.int64); v[-1] = 0
    vs.append(("adv_n256_tail57_asc", v))
    # 8) N=49 (Swin Transformer 7x7 window)
    v = np.linspace(-128, 127, 49).astype(np.int64)
    vs.append(("swin_n49_ramp", v))
    return vs


def self_check():
    print("=== 1. Direct 95-entry Exp LUT vs golden_model.exp_pla_int(h=0.125) ===")
    d = np.arange(0, 256, dtype=np.int64)
    e_lut = exp_direct_lut_int(d)
    e_pla = gm.exp_pla_int(-32 * d, *gm.pla_coeffs(0.125))
    diff = int(np.abs(e_lut - e_pla).max())
    print("  d in [0,255]: max_diff = %d (d=94 -> %d, d=95 -> %d)" % (diff, int(e_lut[94]), int(e_lut[95])))
    assert diff == 0

    print("=== 2. Exhaustive 33,488,896-denominator scan for 64x16-bit Seed LUT + 1/2-step NR ===")
    max_rel_1 = 0.0
    max_rel_2 = 0.0
    max_rel_4_old = 0.0
    underflows = 0
    overflows = 0
    chunk = 1 << 20
    lut_np = np.array(RECIP_SEED_LUT, dtype=np.int64)
    for start in range(65536, 1 << 25, chunk):
        end = min(start + chunk, 1 << 25)
        s = np.arange(start, end, dtype=np.int64)
        p = np.zeros_like(s)
        for bit in range(16, 25):
            p = np.where((s >> bit) != 0, bit, p)
        sh = p - 16
        idx = (s >> (p - 6)) & 63
        r = lut_np[idx] >> sh
        for step in (1, 2):
            sr = (s * r) >> 16
            if int(sr.max()) > (1 << 24):
                underflows += int((sr > (1 << 24)).sum())
            delta = (1 << 24) - sr
            r = r + ((r * delta) >> 24)
            if int(r.max()) > (1 << 24):
                overflows += int((r > (1 << 24)).sum())
            rel = float(np.abs(1.0 - (s.astype(np.float64) * r.astype(np.float64)) / float(1 << 40)).max())
            if step == 1 and rel > max_rel_1:
                max_rel_1 = rel
            if step == 2 and rel > max_rel_2:
                max_rel_2 = rel
        # Compare vs original 4-step LOD
        k_old = np.zeros_like(s)
        sm1 = s - 1
        for bit in range(16, 25):
            k_old = np.where((sm1 >> bit) != 0, bit - 15, k_old)
        r_old = (1 << 24) >> k_old
        for _ in range(4):
            sr_o = (s * r_old) >> 16
            r_old = (r_old * ((2 << 24) - sr_o)) >> 24
        rel_o = np.abs(1.0 - (s.astype(np.float64) * r_old.astype(np.float64)) / float(1 << 40)).max()
        if rel_o > max_rel_4_old:
            max_rel_4_old = float(rel_o)
    print("  Total denominators: %d" % ((1 << 25) - 65536))
    print("  Seed64+1NR: underflows=%d, overflows=%d, max_rel_err=%.6e (%.4f LSB@p=1)" %
          (underflows, overflows, max_rel_1, max_rel_1 * 256.0))
    print("  Seed64+2NR: underflows=%d, overflows=%d, max_rel_err=%.6e" % (underflows, overflows, max_rel_2))
    print("  Orig+4NR  : max_rel_err=%.6e" % max_rel_4_old)
    assert underflows == 0 and overflows == 0

    print("=== 3. Natural-Base Online ROM stats ===")
    print("  k range: [%d, %d], max_kdiff=%d" % (min(NAT_K_LUT), max(NAT_K_LUT), max(NAT_K_LUT) - min(NAT_K_LUT)))
    print("  M20 range: [%d, %d] (< 2^21=%d)" % (min(NAT_M20_LUT), max(NAT_M20_LUT), 1 << 21))
    print("  256 * max(M20) = %d (< 2^29=%d), acc_max = %d (< 2^25=%d)" %
          (256 * max(NAT_M20_LUT), 1 << 29, (256 * max(NAT_M20_LUT)) >> 4, 1 << 25))

    print("=== 4. Adversarial vectors comparison ===")
    c025 = gm.pla_coeffs(0.25)
    for name, v in adversarial_vectors():
        fp = gm.softmax_fp32(v / 8.0)
        o_old = gm.softmax_fixed(v, "pla", 0.25, 4, c025)
        o_dlut = direct_lut_trace(v, 2, True)["out"]
        o_nat = online_nat_trace(v, 2, True)["out"]
        e_old = np.abs(o_old / 256.0 - fp).max() * 256.0
        e_dlut = np.abs(o_dlut / 256.0 - fp).max() * 256.0
        e_nat = np.abs(o_nat / 256.0 - fp).max() * 256.0
        s_dlut = o_dlut.sum() / 256.0
        print("  %-22s N=%3d | h=0.25: %6.4f LSB | DirectLUT+2NR: %6.4f LSB (sum=%.4f) | OnlineNat+2NR: %6.4f LSB" %
              (name, len(v), e_old, e_dlut, s_dlut, e_nat))


if __name__ == "__main__":
    self_check()
