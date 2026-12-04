#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
baseline_cpu.py —— CPU 基线实测（资料包 §8.2）。

  A) fp32      : numpy FP32 safe softmax（exp / sum / div），批量向量化
  B) fixed_fp32: “定点复现”基线——与硬件相同的算法（PLA h=0.125 + LOD 种子/NR×4 + requant），
                 但用 FP32 numpy 运算执行（Electronics 2025 的公平架构对照做法）
  C) golden_int: golden_model 的整数算法（int64 numpy 向量化，与 RTL bit-exact）

口径：单进程单线程（numpy 的 exp/逐元素运算不使用多线程），批量 = 约 2^20 个元素/次，
取多次重复的最小时间。不测功耗（无功率计），能效对比中 CPU 功耗使用标称值并明确标注。
输出：results/cpu_baseline.csv / .json / .md
"""
import csv
import json
import os
import platform
import subprocess
import sys
import time

import numpy as np

from common import RES_DIR, md_table
import golden_model as gm
import softmax_ref as ref

N_LIST = [8, 64, 128, 256]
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


# ------------------------------------------------------------------ B) fixed-point algorithm in FP32
# P0-3: CPU 定点对照与 FPGA 推荐/验收工作点同步到 h=0.125（原为 h=0.5，步长不一致）
H = 0.125
_w_q, _b_q, _lo_q, _h_q = ref.coeffs(3)
W_F = (_w_q / 65536.0).astype(np.float32)
B_F = (_b_q / 65536.0).astype(np.float32)
NSEG = len(W_F)


def softmax_fixed_fp32(q):
    x = q.astype(np.float32) * np.float32(0.125)
    d = x - x.max(axis=1, keepdims=True)                 # <= 0
    u = d + np.float32(16.0)
    zero = u < 0
    u = np.maximum(u, np.float32(0))
    idx = np.minimum((u * np.float32(1.0 / H)).astype(np.int32), NSEG - 1)
    t = u - idx.astype(np.float32) * np.float32(H)
    e = W_F[idx] * t + B_F[idx]
    e[zero] = 0
    s = e.sum(axis=1, keepdims=True)
    r = np.exp2(-np.ceil(np.log2(s))).astype(np.float32)  # LOD seed
    two = np.float32(2.0)
    for _ in range(4):                                    # Newton-Raphson
        r = r * (two - s * r)
    return np.clip(np.rint(e * r * np.float32(256.0)), 0, 255).astype(np.uint8)


# ------------------------------------------------------------------ C) integer golden, vectorised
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


def measure_gemm(n=512, repeat=15):
    """Single-thread sgemm cost per multiply-accumulate (ns/MAC).  Runs in a child process so
    that the BLAS thread-count environment variables take effect."""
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
    except Exception as e:                                   # pragma: no cover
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
    info = dict(cpu=cpu_name(), logical_cpus=os.cpu_count(), python=sys.version.split()[0],
                numpy=np.__version__, os=platform.platform(), repeat=REPEAT, total_elems=TOTAL_ELEMS,
                threads="single process, single thread")
    print("[baseline] CPU: %s | numpy %s" % (info["cpu"], info["numpy"]))
    rows = []
    for n in N_LIST:
        bsz = TOTAL_ELEMS // n
        q = rng.integers(-128, 128, (bsz, n)).astype(np.int8)
        xf = q.astype(np.float32) * np.float32(0.125)
        # ---- sanity: the vectorised integer version equals golden_model.softmax_fixed, FP variants are close
        gi = softmax_golden_int(q)
        for i in range(0, bsz, max(1, bsz // 50)):
            assert np.array_equal(gi[i], gm.softmax_fixed(q[i].astype(np.int64), "pla", 0.125, 4))
        pf = softmax_fp32(xf)
        fx = softmax_fixed_fp32(q)
        err_fx = float(np.abs(fx.astype(np.float64) / 256 - pf).max())
        dif_fx = int(np.abs(fx.astype(np.int64) - gi.astype(np.int64)).max())
        for name, fn, arg in (("fp32", softmax_fp32, xf), ("fixed_fp32", softmax_fixed_fp32, q),
                              ("golden_int", softmax_golden_int, q)):
            t, t_med, t_max = bench(fn, arg)
            elems = bsz * n
            rows.append(dict(impl=name, n=n, batch=bsz, seconds=t, elem_per_s=elems / t,
                             vec_per_s=bsz / t, ns_per_elem=1e9 * t / elems,
                             melem_min=elems / t_max / 1e6, melem_median=elems / t_med / 1e6,
                             melem_max=elems / t / 1e6,
                             max_abs_err_vs_fp32=(err_fx if name == "fixed_fp32" else ""),
                             max_lsb_diff_vs_golden=(dif_fx if name == "fixed_fp32" else "")))
            print("[baseline] %-10s N=%3d batch=%6d : %8.2f Melem/s  (median %.2f, slowest %.2f)" %
                  (name, n, bsz, elems / t / 1e6, elems / t_med / 1e6, elems / t_max / 1e6))
    with open(os.path.join(RES_DIR, "cpu_baseline.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    gemm = measure_gemm()
    if gemm:
        print("[baseline] sgemm %dx%d single thread: %.4f ns per multiply-accumulate" % (gemm["n"], gemm["n"], gemm["ns_per_mac"]))
    with open(os.path.join(RES_DIR, "cpu_baseline.json"), "w", encoding="utf-8") as f:
        json.dump(dict(info=info, rows=rows, gemm=gemm), f, indent=1, ensure_ascii=False)
    name_cn = {"fp32": "A) FP32 numpy", "fixed_fp32": "B) 定点复现(FP32 执行)", "golden_int": "C) golden 整数(int64)"}
    md = ["# CPU 基线实测（自动生成：scripts/baseline_cpu.py）\n",
          "- CPU：%s（%d 逻辑核）；Python %s，numpy %s；%s" % (info["cpu"], info["logical_cpus"], info["python"],
                                                          info["numpy"], info["os"]),
          "- 定点对照工作点：PLA h=0.125、iters=4（与 FPGA 升级后的验收工作点同步，P0-3）。",
          "- 口径：单进程单线程；每次约 2^20 个元素的批量；%d 次重复。表中“最快 Melem/s”是 9 次最小值，" % REPEAT,
          "同时给出中位数与最慢值。不同批次的最快值可以差到约 1.5 倍；吞吐胜负须同时看最快值与中位数，不能只引最快值。\n",
          md_table(["实现", "N", "batch", "最快 Melem/s", "中位 Melem/s", "最慢 Melem/s", "ns/elem", "kvec/s"],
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
