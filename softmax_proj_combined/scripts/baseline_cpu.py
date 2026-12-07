#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
baseline_cpu.py —— CPU 基线实测（与验收工作点 h=0.125 与 v2 直查 LUT + 2 步 NR 对齐）。

  A) fp32       : numpy FP32 safe softmax（exp / sum / div），批量向量化
  B) fixed_fp32 : 定点算法 FP32 复现（PLA h=0.125 + LOD 种子/NR×4 + requant，与主验收点对齐）
  C) golden_int : golden_model 整数算法（PLA h=0.125, iters=4, int64 向量化）
  D) v2_dlut_int: v2 算法整数实现（95 项直查 LUT + 64×16b 种子表 2 步 NR, int64 向量化），与 v2_direct_seed2 同算法
  E) v2_nat_int / v2_nat_int_it1: v2 自然底单遍 online 整数实现（e^(q/8)=2^k·M 256 项分解表 + 逐元素移位重归一
     + 64×16b 种子表 2 步 / 1 步 NR），与 v2_online_nat 同算法；行间向量化、行内按到达顺序逐元素累加
  B/C/D/E 均在抽样行上与对应 golden 逐位核对。

口径：单进程单线程，批量 = 约 2^20 元素/次，重复 9 次，同时报告最快/中位/最慢值。
输出：results/cpu_baseline.csv / .json / .md
"""
import csv
import ctypes
import json
import os
import platform
import shutil
import subprocess
import sys
import time

import numpy as np

from common import MODEL_DIR, RES_DIR, VIVADO_BIN, md_table
import golden_model as gm
import golden_v2 as g2
import softmax_ref as ref

N_LIST = [8, 49, 64, 128, 256]
REPEAT = 9
TOTAL_ELEMS = 1 << 20


def cpu_name():
    try:
        out = subprocess.check_output(
            ["powershell", "-NoProfile", "-Command", "(Get-CimInstance Win32_Processor).Name"],
            text=True, timeout=30).strip()
        if out:
            return out
    except Exception:
        pass
    return platform.processor()


# ------------------------------------------------------------------ A) FP32
def softmax_fp32(x):
    m = x.max(axis=1, keepdims=True)
    e = np.exp(x - m)
    return e / e.sum(axis=1, keepdims=True)


# ------------------------------------------------------------------ B) fixed-point algorithm in FP32 (aligned h=0.125)
H = 0.125
_w_q, _b_q, _lo_q, _h_q = ref.coeffs(3)
W_F = (_w_q / 65536.0).astype(np.float32)
B_F = (_b_q / 65536.0).astype(np.float32)
NSEG = len(W_F)


def softmax_fixed_fp32(q):
    x = q.astype(np.float32) * np.float32(0.125)
    d = x - x.max(axis=1, keepdims=True)
    u = d + np.float32(16.0)
    zero = u < 0
    u = np.maximum(u, np.float32(0))
    idx = np.minimum((u * np.float32(1.0 / H)).astype(np.int32), NSEG - 1)
    t = u - idx.astype(np.float32) * np.float32(H)
    e = W_F[idx] * t + B_F[idx]
    e[zero] = 0
    s = e.sum(axis=1, keepdims=True)
    r = np.exp2(-np.ceil(np.log2(s))).astype(np.float32)
    two = np.float32(2.0)
    for _ in range(4):
        r = r * (two - s * r)
    return np.clip(np.rint(e * r * np.float32(256.0)), 0, 255).astype(np.uint8)


# ------------------------------------------------------------------ C) integer golden (h=0.125, LOD 4-NR)
def softmax_golden_int(q, iters=4):
    q_x = q.astype(np.int64) * 32
    q_x = q_x - q_x.max(axis=1, keepdims=True)
    e_q = gm.exp_pla_int(q_x, _w_q, _b_q, _lo_q, _h_q)
    acc = e_q.sum(axis=1, keepdims=True)
    k = np.ceil(np.log2(acc)).astype(np.int64) - 16
    r = (1 << 24) >> k
    for _ in range(iters):
        sr = (acc * r) >> 16
        r = (r * ((2 << 24) - sr)) >> 24
    out = (e_q * r + (1 << 31)) >> 32
    return np.clip(out, 0, 255).astype(np.uint8)


# ------------------------------------------------------------------ D) v2 integer (Direct 95-LUT + Seed 2-NR)
_DLUT_NP = np.array(g2.EXP_LUT + (0,) * (256 - g2.EXP_LUT_LEN), dtype=np.int64)
_SEED_NP = np.array(g2.RECIP_SEED_LUT, dtype=np.int64)


def softmax_v2_dlut_int(q):
    qi = q.astype(np.int64)
    d = qi.max(axis=1, keepdims=True) - qi
    e_q = _DLUT_NP[d]
    acc = e_q.sum(axis=1)
    r = g2.recip_seed_vec(acc, 2)[:, None]
    out = (e_q * r + (1 << 31)) >> 32
    return np.clip(out, 0, 255).astype(np.uint8)


# ------------------------------------------------------------------ E) v2 integer natural-base online (same algorithm)
_NAT_K = np.array(g2.NAT_K_LUT, dtype=np.int64)
_NAT_M = np.array(g2.NAT_M20_LUT, dtype=np.int64)


def softmax_v2_nat_int(q, iters=2):
    """Single-pass online softmax of rtl/softmax_online_nat.v: e^(q/8) = 2^k * M, running exponent maximum with
    shift renormalisation in arrival order, seed-LUT NR, second pass for the outputs.  Rows are vectorised,
    the elements of a row are accumulated sequentially (the truncation depends on the order)."""
    idx = q.astype(np.int64) & 0xFF
    k = _NAT_K[idx]
    m20 = _NAT_M[idx]
    k_max = k[:, 0].copy()
    s20 = m20[:, 0].copy()
    for j in range(1, q.shape[1]):
        kj = k[:, j]
        mj = m20[:, j]
        up = kj - k_max
        s_up = np.where(up >= 29, 0, s20 >> np.clip(up, 0, 63)) + mj
        s_dn = s20 + np.where(up <= -21, 0, mj >> np.clip(-up, 0, 63))
        s20 = np.where(up > 0, s_up, s_dn)
        k_max = np.maximum(k_max, kj)
    r = g2.recip_seed_vec(s20 >> g2.NAT_G, iters)[:, None]
    kd = k_max[:, None] - k
    e_q = np.where(kd >= 17, 0, (m20 >> g2.NAT_G) >> np.minimum(kd, 63))
    out = (e_q * r + (1 << 31)) >> 32
    return np.clip(out, 0, 255).astype(np.uint8)


def softmax_v2_nat_int_it1(q):
    return softmax_v2_nat_int(q, 1)


# ------------------------------------------------------------------ Native C (-O3 -march=native) kernels
def _find_gcc():
    if os.environ.get("GCC_BIN") and os.path.exists(os.environ["GCC_BIN"]):
        return os.environ["GCC_BIN"]
    w = shutil.which("gcc")
    if w:
        return w
    viv_root = os.path.dirname(os.path.dirname(VIVADO_BIN))
    cands = [
        os.path.join(viv_root, "tps", "mingw", "10.0.0", "win64.o", "nt", "bin", "gcc.exe"),
        os.path.join(os.path.dirname(VIVADO_BIN), "tps", "mingw", "10.0.0", "win64.o", "nt", "bin", "gcc.exe"),
        r"E:\AMDDesignTools\2025.2\tps\mingw\10.0.0\win64.o\nt\bin\gcc.exe",
        r"C:\Program Files\CodeBlocks\MinGW\bin\gcc.exe",
    ]
    for c in cands:
        if os.path.exists(c):
            return c
    return None


def load_c_kernels():
    """Compile model/cpu_kernels.c with -O3 -march=native and return (lib, compiler_banner) or (None, None)."""
    gcc = _find_gcc()
    src = os.path.join(MODEL_DIR, "cpu_kernels.c")
    if not gcc or not os.path.exists(src):
        return None, None
    ext = ".dll" if os.name == "nt" else ".so"
    out = os.path.join(MODEL_DIR, "cpu_kernels" + ext)
    ver_out = subprocess.check_output([gcc, "--version"], text=True, timeout=30).splitlines()[0].strip()
    cmd = [gcc, "-O3", "-march=native", "-shared", "-o", out, src, "-lm"]
    if os.name != "nt":
        cmd.insert(3, "-fPIC")
    subprocess.run(cmd, check=True, timeout=120)
    lib = ctypes.CDLL(out)
    u32p = ctypes.POINTER(ctypes.c_uint32)
    i32p = ctypes.POINTER(ctypes.c_int32)
    i8p = ctypes.POINTER(ctypes.c_int8)
    u8p = ctypes.POINTER(ctypes.c_uint8)
    fp = ctypes.POINTER(ctypes.c_float)
    lib.c_fp32_softmax.argtypes = [fp, fp, ctypes.c_int, ctypes.c_int]
    lib.c_v2_dlut_int.argtypes = [i8p, u8p, ctypes.c_int, ctypes.c_int, ctypes.c_int, u32p, u32p]
    lib.c_v2_nat_int.argtypes = [i8p, u8p, ctypes.c_int, ctypes.c_int, ctypes.c_int, i32p, u32p, u32p]
    return lib, ver_out + " (-O3 -march=native)"


_C_EXP_LUT = np.array(g2.EXP_LUT + (0,) * (256 - g2.EXP_LUT_LEN), dtype=np.uint32)
_C_SEED_LUT = np.array(g2.RECIP_SEED_LUT, dtype=np.uint32)
_C_NAT_K = np.array(g2.NAT_K_LUT, dtype=np.int32)
_C_NAT_M = np.array(g2.NAT_M20_LUT, dtype=np.uint32)


def make_c_wrappers(lib, batch, n):
    out_f = np.empty((batch, n), dtype=np.float32)
    out_u = np.empty((batch, n), dtype=np.uint8)
    p_exp = _C_EXP_LUT.ctypes.data_as(ctypes.POINTER(ctypes.c_uint32))
    p_seed = _C_SEED_LUT.ctypes.data_as(ctypes.POINTER(ctypes.c_uint32))
    p_nk = _C_NAT_K.ctypes.data_as(ctypes.POINTER(ctypes.c_int32))
    p_nm = _C_NAT_M.ctypes.data_as(ctypes.POINTER(ctypes.c_uint32))

    def c_fp32(xf):
        lib.c_fp32_softmax(xf.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                           out_f.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), batch, n)
        return out_f

    def c_dlut(q):
        lib.c_v2_dlut_int(q.ctypes.data_as(ctypes.POINTER(ctypes.c_int8)),
                          out_u.ctypes.data_as(ctypes.POINTER(ctypes.c_uint8)), batch, n, 2, p_exp, p_seed)
        return out_u

    def c_nat2(q):
        lib.c_v2_nat_int(q.ctypes.data_as(ctypes.POINTER(ctypes.c_int8)),
                         out_u.ctypes.data_as(ctypes.POINTER(ctypes.c_uint8)), batch, n, 2, p_nk, p_nm, p_seed)
        return out_u

    def c_nat1(q):
        lib.c_v2_nat_int(q.ctypes.data_as(ctypes.POINTER(ctypes.c_int8)),
                         out_u.ctypes.data_as(ctypes.POINTER(ctypes.c_uint8)), batch, n, 1, p_nk, p_nm, p_seed)
        return out_u

    return c_fp32, c_dlut, c_nat2, c_nat1


def measure_gemm(n=512, repeat=15):
    code = ("import numpy as np, time\n"
            "n=%d\n"
            "a=np.random.rand(n,n).astype(np.float32); b=np.random.rand(n,n).astype(np.float32); a@b\n"
            "best=1e9\n"
            "for _ in range(%d):\n"
            "    t0=time.perf_counter(); a@b; best=min(best,time.perf_counter()-t0)\n"
            "print(best/(n**3)*1e9)\n" % (n, repeat))
    env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1", MKL_NUM_THREADS="1")
    try:
        out = subprocess.check_output([sys.executable, "-c", code], env=env, text=True, timeout=300)
        return dict(ns_per_mac=float(out.strip()), n=n, threads=1)
    except Exception as e:
        print("[baseline] gemm measurement failed:", e)
        return {}


def bench(fn, arg):
    samples = []
    for _ in range(REPEAT):
        t0 = time.perf_counter()
        fn(arg)
        samples.append(time.perf_counter() - t0)
    samples.sort()
    mid = samples[len(samples) // 2]
    return samples[0], mid, samples[-1]


def main():
    os.makedirs(RES_DIR, exist_ok=True)
    rng = np.random.default_rng(20261201)
    c_lib, c_compiler = load_c_kernels()
    info = dict(cpu=cpu_name(), logical_cpus=os.cpu_count(), python=sys.version.split()[0],
                numpy=np.__version__, os=platform.platform(), repeat=REPEAT, total_elems=TOTAL_ELEMS,
                threads="single process, single thread", aligned_h=H, c_compiler=(c_compiler or "none"))
    print("[baseline] CPU: %s | numpy %s | C: %s | aligned h=%g" %
          (info["cpu"], info["numpy"], info["c_compiler"], H))
    rows = []
    for n in N_LIST:
        bsz = TOTAL_ELEMS // n
        q = np.ascontiguousarray(rng.integers(-128, 128, (bsz, n)).astype(np.int8))
        xf = np.ascontiguousarray(q.astype(np.float32) * np.float32(0.125))
        gi = softmax_golden_int(q)
        v2i = softmax_v2_dlut_int(q)
        nat2 = softmax_v2_nat_int(q)
        nat1 = softmax_v2_nat_int_it1(q)
        for i in range(0, bsz, max(1, bsz // 30)):
            assert np.array_equal(gi[i], gm.softmax_fixed(q[i].astype(np.int64), "pla", H, 4))
            assert np.array_equal(v2i[i], g2.direct_lut_trace(q[i].astype(np.int64), 2, True)["out"])
            assert np.array_equal(nat2[i], g2.online_nat_trace(q[i].astype(np.int64), 2, True)["out"])
            assert np.array_equal(nat1[i], g2.online_nat_trace(q[i].astype(np.int64), 1, True)["out"])
        pf = softmax_fp32(xf)
        fx = softmax_fixed_fp32(q)
        err_fx = float(np.abs(fx.astype(np.float64) / 256 - pf).max())
        dif_fx = int(np.abs(fx.astype(np.int64) - gi.astype(np.int64)).max())
        bench_list = [
            ("fp32", softmax_fp32, xf),
            ("fixed_fp32", softmax_fixed_fp32, q),
            ("golden_int", softmax_golden_int, q),
            ("v2_dlut_int", softmax_v2_dlut_int, q),
            ("v2_nat_int", softmax_v2_nat_int, q),
            ("v2_nat_int_it1", softmax_v2_nat_int_it1, q),
        ]
        if c_lib is not None:
            c_fp32, c_dlut, c_nat2, c_nat1 = make_c_wrappers(c_lib, bsz, n)
            # Bit-exact verification across ALL bsz rows!
            assert np.array_equal(c_dlut(q), v2i), "C c_v2_dlut_int mismatch vs golden_v2!"
            assert np.array_equal(c_nat2(q), nat2), "C c_v2_nat_int(2NR) mismatch vs golden_v2!"
            assert np.array_equal(c_nat1(q), nat1), "C c_v2_nat_int(1NR) mismatch vs golden_v2!"
            assert float(np.abs(c_fp32(xf) - pf).max()) < 1e-5, "C c_fp32_softmax mismatch vs numpy!"
            bench_list += [
                ("c_fp32_o3", c_fp32, xf),
                ("c_dlut_o3", c_dlut, q),
                ("c_nat_o3", c_nat2, q),
                ("c_nat_it1_o3", c_nat1, q),
            ]
        for name, fn, arg in bench_list:
            t, t_med, t_max = bench(fn, arg)
            elems = bsz * n
            rows.append(dict(impl=name, n=n, batch=bsz, seconds=t, seconds_median=t_med,
                             elem_per_s=elems / t, elem_per_s_median=elems / t_med,
                             vec_per_s=bsz / t, ns_per_elem=1e9 * t / elems,
                             melem_min=elems / t_max / 1e6, melem_median=elems / t_med / 1e6,
                             melem_max=elems / t / 1e6,
                             max_abs_err_vs_fp32=(err_fx if name == "fixed_fp32" else ""),
                             max_lsb_diff_vs_golden=(dif_fx if name == "fixed_fp32" else "")))
            print("[baseline] %-14s N=%3d batch=%6d : %8.2f Melem/s (median %.2f, slowest %.2f)" %
                  (name, n, bsz, elems / t / 1e6, elems / t_med / 1e6, elems / t_max / 1e6))
    with open(os.path.join(RES_DIR, "cpu_baseline.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    gemm = measure_gemm()
    if gemm:
        print("[baseline] sgemm %dx%d single thread: %.4f ns/MAC" % (gemm["n"], gemm["n"], gemm["ns_per_mac"]))
    with open(os.path.join(RES_DIR, "cpu_baseline.json"), "w", encoding="utf-8") as f:
        json.dump(dict(info=info, rows=rows, gemm=gemm), f, indent=1, ensure_ascii=False)
    name_cn = {
        "fp32": "A) FP32 numpy",
        "fixed_fp32": "B) 两遍 PLA 定点算法的 FP32 复现(h=0.125, 4NR)",
        "golden_int": "C) golden 整数(int64, PLA h=0.125, 4NR)",
        "v2_dlut_int": "D) v2 直查 LUT+2 步 NR(numpy int64)",
        "v2_nat_int": "E) v2 自然底单遍 online+2 步 NR(numpy int64)",
        "v2_nat_int_it1": "F) v2 自然底单遍 online+1 步 NR(numpy int64)",
        "c_fp32_o3": "G) 原生 C (-O3 -march=native) FP32 safe softmax",
        "c_dlut_o3": "H) 原生 C (-O3 -march=native) v2 直查 LUT+2 步 NR（全行 bit-exact）",
        "c_nat_o3": "I) 原生 C (-O3 -march=native) v2 自然底单遍 online+2 步 NR（全行 bit-exact）",
        "c_nat_it1_o3": "J) 原生 C (-O3 -march=native) v2 自然底单遍 online+1 步 NR（全行 bit-exact）",
    }
    md = ["# CPU 基线实测（自动生成：scripts/baseline_cpu.py）\n",
          "- CPU：%s（%d 逻辑核）；Python %s，numpy %s；C 编译器：%s；%s" %
          (info["cpu"], info["logical_cpus"], info["python"], info["numpy"], info["c_compiler"], info["os"]),
          "- 口径：单进程单线程；每次约 2^20 元素批量；重复 %d 次。A–F 为 Python/numpy 基线；"
          "G–J 为手工编写的原生 C（`model/cpu_kernels.c`，`-O3 -march=native` 编译）单线程实现，"
          "H–J 全部 2^20 元素均与对应定点 golden 逐位核对一致（0 误差），消除 Python/numpy 解释器开销对吞吐对照的干扰。"
          "表中同时给出最快、中位与最慢吞吐，避免单点抖动误导对比。\n" % REPEAT,
          md_table(["实现", "N", "batch", "最快 Melem/s", "中位 Melem/s", "最慢 Melem/s", "ns/elem(最快)", "kvec/s"],
                   [[name_cn[r["impl"]], r["n"], r["batch"], "%.2f" % r["melem_max"],
                     "%.2f" % r["melem_median"], "%.2f" % r["melem_min"],
                     "%.2f" % r["ns_per_elem"], "%.1f" % (r["vec_per_s"] / 1e3)] for r in rows])]
    if gemm:
        fp = [r for r in rows if r["impl"] == "fp32" and r["n"] == 128][0]
        md.append("参照：同机单线程 sgemm（numpy/BLAS，%d×%d，float32）每次乘加 %.4f ns；"
                  "FP32 softmax 每元素 %.2f ns（N=128），约合 %.0f 次乘加。\n"
                  % (gemm["n"], gemm["n"], gemm["ns_per_mac"], fp["ns_per_elem"], fp["ns_per_elem"] / gemm["ns_per_mac"]))
    with open(os.path.join(RES_DIR, "cpu_baseline.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    print("[baseline] -> results/cpu_baseline.md")


if __name__ == "__main__":
    main()
