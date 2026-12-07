#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_synth.py —— 一条命令跑 Vivado 综合 + 实现（OOC），分列接口与片内 reg-to-reg 时序并汇总。

  python scripts/run_synth.py                 # 默认：基线主设计 + 单路线 + v2 核心变体
  python scripts/run_synth.py --all           # 全部变体（含 Fmax 探索、禁 DSP、v2 250MHz 验证）
  python scripts/run_synth.py --only v2_direct_seed2,v2_online_nat
  python scripts/run_synth.py --collect       # 不跑工具，只重新汇总 syn/*/ 的报告

每个变体在 syn/<variant>/build_manifest.json 记录：综合读入的全部 rtl/*.v 与 synth.tcl 的 SHA-256
（启动 Vivado 前采集、结束后复核未变）、generics/器件/约束、vivado.log 工具头中的真实版本与 build 号、
以及 post_synth/post_route DCP、功能网表与各报告的 SHA-256。
频率口径：只对全部检查通过（MET）的变体给出“保证频率”（= 约束频率）；违例变体不给任何 Fmax。
"""
import argparse
import csv
import json
import os
import re
import shutil
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

from common import (FPGA_PART, RES_DIR, ROOT, RTL_DIR, SYN_DIR, digest_of, log_tool_version, md_table, part_family,
                    read_text, run_cmd, sha256_dir, sha256_file, tool, vivado_version)

PART = FPGA_PART
IO_DELAY_FRAC = 0.2
MANIFEST_OUTPUTS = ("post_synth.dcp", "post_route.dcp", "softmax_top_funcsim.v", "summary.txt", "constraints.xdc",
                    "timing_route.rpt", "timing_paths_reg2reg.rpt", "util_route.rpt", "util_route_hier.rpt",
                    "check_timing.rpt", "route_status.rpt", "power.rpt", "vivado.log")

# name -> (period_ns, generics, max_dsp, description)
VARIANTS = {
    # ---- 基线架构（与原提交 43033c4 功能逐位一致，含 P1-1/P1-2 时序修复）
    "full":           (5.0, [], -1, "基线主设计：PLA(h 运行时可配) + i-exp，LOD 4 步倒数"),
    "pla_h1":         (5.0, ["FIX_MODE=0", "FIX_H=0"], -1, "基线单路线：仅 PLA h=1（16 段）"),
    "pla_h0p5":       (5.0, ["FIX_MODE=0", "FIX_H=1"], -1, "基线单路线：仅 PLA h=0.5（32 段）"),
    "pla_h0p25":      (5.0, ["FIX_MODE=0", "FIX_H=2"], -1, "基线单路线：仅 PLA h=0.25（64 段）"),
    "pla_h0p125":     (5.0, ["FIX_MODE=0", "FIX_H=3"], -1, "基线单路线：仅 PLA h=0.125（128 段）"),
    "iexp":           (5.0, ["FIX_MODE=1"], -1, "基线单路线：仅 i-exp（无 ROM）"),
    "full_online":    (5.0, ["EN_ONLINE=1"], -1, "基线 + online 单遍 base-2（cfg_mode=3）"),
    "pla_h0p5_nodsp": (5.0, ["FIX_MODE=0", "FIX_H=1"], 0, "纯 LUT 对照：PLA h=0.5 禁用 DSP"),
    "iexp_nodsp":     (5.0, ["FIX_MODE=1"], 0, "纯 LUT 对照：i-exp 禁用 DSP"),
    "full_p4p0":      (4.0, [], -1, "基线主设计 Fmax 探索：4.0 ns（250 MHz）"),
    "full_p3p5":      (3.5, [], -1, "基线主设计 Fmax 探索：3.5 ns（285.7 MHz）"),
    "full_p3p0":      (3.0, [], -1, "基线主设计 Fmax 探索：3.0 ns（333.3 MHz）"),
    # ---- v2 架构升级变体（64×16b seed_m1 倒数表 + 直查 LUT + 自然底 Online + Attention Mask）
    "v2_direct_seed2":    (5.0, ["FIX_MODE=2", "USE_SEED_LUT=1"], -1,
                           "v2 推荐两遍版：95 项直查 Exp LUT(0 DSP) + 64×16b 种子表(1~2 步 NR)"),
    "v2_direct_mask":     (5.0, ["FIX_MODE=2", "USE_SEED_LUT=1", "EN_MASK=1"], -1,
                           "v2 推荐两遍版 + Attention Mask（s_axis_tuser, 9-bit in_buf）"),
    "v2_online_nat":      (5.0, ["FIX_MODE=3", "EN_ONLINE=2", "USE_SEED_LUT=1"], -1,
                           "v2 自然底单遍版：e^(q/8)=2^k·M 单口 256×26 ROM + 64×16b 种子表"),
    "v2_online_nat_mask": (5.0, ["FIX_MODE=3", "EN_ONLINE=2", "USE_SEED_LUT=1", "EN_MASK=1"], -1,
                           "v2 自然底单遍版 + Attention Mask（s_axis_tuser, 9-bit in_buf）"),
    "v2_full":            (5.0, ["EN_DIRECT_LUT=1", "EN_ONLINE=2", "USE_SEED_LUT=1"], -1,
                           "v2 全可配置版：PLA + i-exp + 直查 LUT + 自然底 Online + 64×16b 种子表"),
    "v2_full_mask":       (5.0, ["EN_DIRECT_LUT=1", "EN_ONLINE=2", "USE_SEED_LUT=1", "EN_MASK=1"], -1,
                           "v2 全可配置版 + Attention Mask（全 4 路线 + 掩码）"),
    "v2_direct_p4p0":     (4.0, ["FIX_MODE=2", "USE_SEED_LUT=1"], -1,
                           "v2 直查两遍版 250 MHz 验证（4.0 ns）"),
    "v2_online_nat_p4p0": (4.0, ["FIX_MODE=3", "EN_ONLINE=2", "USE_SEED_LUT=1"], -1,
                           "v2 自然底单遍版 250 MHz 验证（4.0 ns）"),
    # ---- 严格 top-1 保持构建（EN_TOP1=1：先导元素 + softmax_top1 并列裁决级）
    "v2_direct_top1":     (5.0, ["FIX_MODE=2", "USE_SEED_LUT=1", "EN_TOP1=1"], -1,
                           "v2 直查两遍版 + 严格 top-1 并列裁决（EN_TOP1=1）"),
    "v2_online_nat_top1": (5.0, ["FIX_MODE=3", "EN_ONLINE=2", "USE_SEED_LUT=1", "EN_TOP1=1"], -1,
                           "v2 自然底单遍版 + 严格 top-1 并列裁决（EN_TOP1=1）"),
    "full_top1":          (5.0, ["EN_TOP1=1"], -1,
                           "基线主设计 + 严格 top-1 并列裁决（EN_TOP1=1）"),
    "v2_full_mask_top1":  (5.0, ["EN_DIRECT_LUT=1", "EN_ONLINE=2", "USE_SEED_LUT=1", "EN_MASK=1", "EN_TOP1=1"], -1,
                           "v2 全可配置版 + Attention Mask + 严格 top-1 并列裁决"),
}

START_STAGGER_S = 25
_start_lock = threading.Lock()
_last_start = [0.0]

DEFAULT_SET = ["full", "pla_h1", "pla_h0p5", "pla_h0p25", "pla_h0p125", "iexp",
               "v2_direct_seed2", "v2_direct_mask", "v2_online_nat", "v2_online_nat_mask",
               "v2_full", "v2_full_mask",
               "v2_direct_top1", "v2_online_nat_top1", "full_top1", "v2_full_mask_top1"]
MUST_MET = set(DEFAULT_SET + ["full_online"])


def log(msg):
    print("[synth %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def synth_inputs():
    """Everything scripts/synth.tcl reads: every rtl/*.v (it globs the directory) and the Tcl itself."""
    rtl = sha256_dir(RTL_DIR, (".v",))
    return dict(rtl=rtl, rtl_digest=digest_of(rtl),
                synth_tcl=sha256_file(os.path.join(ROOT, "scripts", "synth.tcl")))


def write_build_manifest(name, inputs, started, rc, attempts=1):
    period, generics, max_dsp, _ = VARIANTS[name]
    outdir = os.path.join(SYN_DIR, name)
    ver, build = log_tool_version(os.path.join(outdir, "vivado.log"))
    man = dict(variant=name, generics=generics, period_ns=period, part=PART, max_dsp=max_dsp,
               io_delay_ns=round(IO_DELAY_FRAC * period, 3), vivado_version=ver, vivado_build=build,
               started=started, finished=time.strftime("%Y-%m-%d %H:%M:%S"), rc=rc, attempts=attempts,
               inputs=inputs, inputs_unchanged=(synth_inputs() == inputs),
               outputs={f: sha256_file(os.path.join(outdir, f)) for f in MANIFEST_OUTPUTS
                        if os.path.exists(os.path.join(outdir, f))})
    with open(os.path.join(outdir, "build_manifest.json"), "w", encoding="utf-8") as f:
        json.dump(man, f, indent=1, ensure_ascii=False)
    return man


def run_variant(name):
    period, generics, max_dsp, _ = VARIANTS[name]
    outdir = os.path.join(SYN_DIR, name)
    os.makedirs(outdir, exist_ok=True)
    for old_f in ("build_manifest.json", "vivado_failed_attempt1.log"):
        p = os.path.join(outdir, old_f)
        if os.path.exists(p):
            os.remove(p)
    # Fix F2 parallel-launch race: give every concurrent Vivado process its own isolated
    # TEMP / TMP / XILINX_LOCAL_USER_DATA / -tempDir directory (forward slashes for Vivado Tcl).
    iso_tmp = os.path.join(outdir, "_vivado_tmp")
    iso_tmp_posix = iso_tmp.replace("\\", "/")
    cmd = [tool("vivado"), "-mode", "batch", "-nojournal", "-tempDir", iso_tmp_posix,
           "-log", os.path.join(outdir, "vivado.log"),
           "-source", os.path.join(ROOT, "scripts", "synth.tcl"),
           "-tclargs", outdir, str(period), PART, str(max_dsp), "%.3f" % (IO_DELAY_FRAC * period)] + generics
    for attempt in (1, 2):
        with _start_lock:
            wait = _last_start[0] + START_STAGGER_S - time.time()
            if wait > 0:
                time.sleep(wait)
            _last_start[0] = time.time()
        if os.path.exists(os.path.join(outdir, "summary.txt")):
            os.remove(os.path.join(outdir, "summary.txt"))
        shutil.rmtree(iso_tmp, ignore_errors=True)
        os.makedirs(iso_tmp, exist_ok=True)
        env = dict(os.environ, TEMP=iso_tmp, TMP=iso_tmp, XILINX_LOCAL_USER_DATA="no")
        inputs = synth_inputs()
        started = time.strftime("%Y-%m-%d %H:%M:%S")
        rc, sec = run_cmd(cmd, outdir, os.path.join(outdir, "run_stdout.log"), env=env)
        shutil.rmtree(iso_tmp, ignore_errors=True)
        vl = read_text(os.path.join(outdir, "vivado.log")) if os.path.exists(os.path.join(outdir, "vivado.log")) else ""
        if re.search(r"Designutils 20-1307", vl) or re.search(r"^ERROR:", vl, re.M):
            log("%-18s constraint/error check failed (20-1307 or ERROR in vivado.log)" % name)
            rc = 1
        sp = os.path.join(outdir, "summary.txt")
        if os.path.exists(sp):
            kv = dict(line.strip().split("=", 1) for line in read_text(sp).splitlines() if "=" in line)
            miss = kv.get("input_delay_missing")
            if miss is None or miss != "0":
                log("%-18s input_delay_missing=%s (must be 0)" % (name, miss))
                rc = 1
        if rc == 0 and os.path.exists(sp):
            man = write_build_manifest(name, inputs, started, rc, attempts=attempt)
            if not man["inputs_unchanged"]:
                log("%-18s RTL / synth.tcl changed while Vivado was running" % name)
                rc = 1
        log("%-18s finished rc=%d in %.0fs%s" % (name, rc, sec, "" if attempt == 1 else " (retry)"))
        if rc == 0 and os.path.exists(sp):
            break
        if attempt == 1:
            keep = os.path.join(outdir, "vivado_failed_attempt1.log")
            vlog = os.path.join(outdir, "vivado.log")
            if os.path.exists(vlog):
                try:
                    os.replace(vlog, keep)
                except OSError:
                    time.sleep(2)
            log("%-18s FAILED, retrying once" % name)
    return name, rc, sec


def grab(pattern, text, cast=float, default=None, flags=re.M):
    m = re.search(pattern, text, flags)
    if not m:
        return default
    try:
        return cast(m.group(1).replace(",", ""))
    except ValueError:
        return default


def collect(name):
    outdir = os.path.join(SYN_DIR, name)
    period, generics, max_dsp, desc = VARIANTS.get(name, (None, [], -1, ""))
    r = dict(variant=name, desc=desc, generics=" ".join(generics), max_dsp=max_dsp, period_ns=period, ok=False)
    sp = os.path.join(outdir, "summary.txt")
    if not os.path.exists(sp):
        return r
    kv = dict(line.strip().split("=", 1) for line in read_text(sp).splitlines() if "=" in line)
    r["part"] = kv.get("part", PART)
    r["period_ns"] = float(kv["period_ns"])
    r["wns_ns"] = float(kv["wns_ns"])
    r["whs_ns"] = float(kv["whs_ns"])
    r["fail_endpoints"] = int(kv["tns_failing_endpoints"])
    r["out_fail_endpoints"] = int(kv.get("out_failing_endpoints", 0))
    r["int_fail_endpoints"] = int(kv.get("int_failing_endpoints", 0))
    r["in2reg_fail_endpoints"] = int(kv.get("in2reg_failing_endpoints", 0))
    r["non_out_fail_endpoints"] = max(0, r["fail_endpoints"] - r["out_fail_endpoints"])
    r["wns_logic_levels"] = kv.get("wns_logic_levels", "")
    r["wns_from"] = kv.get("wns_startpoint", "")
    r["wns_to"] = kv.get("wns_endpoint", "")
    # Internal reg-to-reg timing (separated from OOC I/O boundary)
    if "int_wns_ns" in kv:
        r["int_wns_ns"] = float(kv["int_wns_ns"])
        r["int_logic_levels"] = kv.get("int_logic_levels", "")
        r["int_from"] = kv.get("int_startpoint", "")
        r["int_to"] = kv.get("int_endpoint", "")
        r["int_datapath_delay"] = kv.get("int_datapath_delay", "")
    else:
        r["int_wns_ns"] = ""
        r["int_logic_levels"] = ""
        r["int_from"] = ""
        r["int_to"] = ""
        r["int_datapath_delay"] = ""
    r["in2reg_wns_ns"] = float(kv["in2reg_wns_ns"]) if "in2reg_wns_ns" in kv else ""
    r["reg2out_wns_ns"] = float(kv["reg2out_wns_ns"]) if "reg2out_wns_ns" in kv else ""
    u = read_text(os.path.join(outdir, "util_route.rpt"))
    num = r"\|\s*([\d,]+)\s*\|"
    r["lut"] = grab(r"\|\s*Slice LUTs\s*" + num, u, int)
    r["lut_logic"] = grab(r"\|\s*LUT as Logic\s*" + num, u, int)
    r["lut_mem"] = grab(r"\|\s*LUT as Memory\s*" + num, u, int)
    r["ff"] = grab(r"\|\s*Slice Registers\s*" + num, u, int)
    r["f7"] = grab(r"\|\s*F7 Muxes\s*" + num, u, int)
    r["f8"] = grab(r"\|\s*F8 Muxes\s*" + num, u, int)
    r["slice"] = grab(r"\|\s*Slice\s*" + num, u, int)
    r["dsp"] = grab(r"\|\s*DSPs\s*" + num, u, int)
    r["bram_tile"] = grab(r"\|\s*Block RAM Tile\s*\|\s*([\d.]+)\s*\|", u, float)
    r["carry4"] = grab(r"\|\s*CARRY4\s*" + num, u, int, 0)
    p = read_text(os.path.join(outdir, "power.rpt"))
    r["p_total_w"] = grab(r"Total On-Chip Power \(W\)\s*\|\s*([\d.]+)", p)
    r["p_dynamic_w"] = grab(r"Dynamic \(W\)\s*\|\s*([\d.]+)", p)
    r["p_static_w"] = grab(r"Device Static \(W\)\s*\|\s*([\d.]+)", p)
    r["p_confidence"] = grab(r"Confidence Level\s*\|\s*(\w+)", p, str)
    vl = read_text(os.path.join(outdir, "vivado.log"))
    all_crit = re.findall(r"^CRITICAL WARNING.*$", vl, re.M)
    # Vivado 2025.2 promotes [Route 35-39] (timing not met) to CRITICAL WARNING; keep constraint/flow checks strict.
    r["crit_warnings"] = sum(1 for w in all_crit if "[Route 35-39]" not in w)
    r["errors"] = len(re.findall(r"^ERROR", vl, re.M))
    tr_path = os.path.join(outdir, "timing_route.rpt")
    tr = read_text(tr_path) if os.path.exists(tr_path) else ""

    def nports(pat, text):
        mm = re.search(pat, text)
        return int(mm.group(1)) if mm else None
    if "input_delay_missing" in kv:
        r["in_delay_missing"] = kv["input_delay_missing"]
    else:
        n_in = nports(r"There are (\d+) input ports with no input delay specified", tr)
        r["in_delay_missing"] = str(n_in) if n_in is not None else "n/a"
    n_out = nports(r"There are (\d+) ports with no output delay specified", tr)
    r["out_delay_missing"] = n_out if n_out is not None else "n/a"
    r["constraint_ok"] = (r["in_delay_missing"] == "0" and r["out_delay_missing"] == 0
                          and r["crit_warnings"] == 0 and r["errors"] == 0
                          and "Designutils 20-1307" not in vl)
    rs = read_text(os.path.join(outdir, "route_status.rpt")) if os.path.exists(os.path.join(outdir, "route_status.rpt")) else ""
    r["route_errors"] = grab(r"# of nets with routing errors\.*\s*:\s*(\d+)", rs, int, -1)
    r["ok"] = (r["wns_ns"] >= 0 and r["whs_ns"] >= 0 and r["fail_endpoints"] == 0 and r["errors"] == 0
               and r["constraint_ok"] and r["route_errors"] == 0)
    # Frequency is reported for MET variants only: the guaranteed value is the constraint itself.
    # The internal reg-to-reg figure is an estimate from the slack of that run, never a guarantee;
    # a violated variant gets no Fmax of any kind (the OOC I/O budget scales with the period).
    r["fmax_met_mhz"] = (1000.0 / r["period_ns"]) if r["ok"] else ""
    r["int_fmax_est_mhz"] = (1000.0 / (r["period_ns"] - r["int_wns_ns"])) if (r["ok"] and r["int_wns_ns"] != "") else ""
    # provenance: tool banner of this run + hashes recorded by run_variant()
    r["vivado_ver"], r["vivado_build"] = log_tool_version(os.path.join(outdir, "vivado.log"))
    mp = os.path.join(outdir, "build_manifest.json")
    man = {}
    if os.path.exists(mp):
        with open(mp, "r", encoding="utf-8") as f:
            man = json.load(f)
    outs = man.get("outputs", {})
    r["built_at"] = man.get("finished", "")
    r["attempts"] = man.get("attempts", 1)
    r["rtl_digest"] = man.get("inputs", {}).get("rtl_digest", "")
    r["dcp_sha256"] = outs.get("post_route.dcp", "")
    r["netlist_sha256"] = outs.get("softmax_top_funcsim.v", "")
    r["manifest_ok"] = bool(man) and man.get("inputs_unchanged") is True and all(
        os.path.exists(os.path.join(outdir, f)) and sha256_file(os.path.join(outdir, f)) == h
        for f, h in outs.items()) and "post_route.dcp" in outs and "softmax_top_funcsim.v" in outs
    return r



def write_summary(rows):
    os.makedirs(RES_DIR, exist_ok=True)
    keys = ["variant", "desc", "part", "generics", "max_dsp", "period_ns",
            "wns_ns", "whs_ns", "int_wns_ns", "int_logic_levels", "int_datapath_delay",
            "int_from", "int_to", "in2reg_wns_ns", "reg2out_wns_ns",
            "fail_endpoints", "out_fail_endpoints", "int_fail_endpoints", "in2reg_fail_endpoints", "non_out_fail_endpoints",
            "fmax_met_mhz", "int_fmax_est_mhz", "lut", "lut_logic", "lut_mem", "ff", "dsp", "bram_tile", "f7", "f8",
            "carry4", "slice",
            "p_total_w", "p_dynamic_w", "p_static_w", "p_confidence", "wns_logic_levels", "wns_from", "wns_to",
            "crit_warnings", "errors", "route_errors", "in_delay_missing", "out_delay_missing", "constraint_ok", "ok",
            "vivado_ver", "vivado_build", "built_at", "attempts", "rtl_digest", "dcp_sha256", "netlist_sha256", "manifest_ok"]
    with open(os.path.join(RES_DIR, "synth_summary.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
        wr.writeheader()
        for r in rows:
            wr.writerow(r)
    part_used = rows[0].get("part", PART) if rows else PART
    tools = sorted({"%s (SW Build %s)" % (r.get("vivado_ver"), r.get("vivado_build")) for r in rows if "wns_ns" in r})

    def f_opt(v, fmt="%.3f"):
        return "—" if v == "" or v is None else fmt % float(v)

    md = ["# 综合/实现汇总（自动生成：scripts/run_synth.py）\n",
          "器件 `%s`（%s），Vivado %s（版本与 build 号取自各变体 `vivado.log` 的工具头），out-of-context（OOC）综合 + 布局布线。"
          "非时钟输入建立时间与全部输出的外部延迟预算 = 时钟周期的 %d%%；输入 hold 设 `set_false_path -hold` 仅作 OOC 阶段豁免（系统集成至共享时钟树后须重签 I/O Hold）。"
          "下表将 **OOC 全接口 WNS** 与 **布线后片内 `reg-to-reg` WNS** 分列，并拆分总违例端点与非输出违例端点。"
          "频率口径：**保证频率只对时序收敛（MET）变体给出，且就是该变体的约束频率**；"
          "“片内裕量折算”是 `1000/(T−片内WNS)` 的估算值，仅供参考、不是保证频率；"
          "因外部 I/O 预算随周期按 20%% 联动，**违例（VIOLATED）变体不给出任何 Fmax**。\n"
          % (part_used, part_family(part_used), " / ".join(tools), int(100 * IO_DELAY_FRAC)),
          md_table(["变体", "约束(ns)", "保证频率(MHz，仅 MET)", "OOC WNS(ns)", "WHS(ns)", "片内 reg2reg WNS(ns)",
                    "片内裕量折算(MHz，估算非保证)",
                    "违例端点(总/非输出)", "输入delay缺失", "LUT", "其中LUTRAM", "FF", "DSP", "BRAM",
                    "总功耗(W)", "动态(W)", "时序"],
                   [[r["variant"], r.get("period_ns"),
                     f_opt(r.get("fmax_met_mhz"), "%.1f"),
                     "%+.3f" % r["wns_ns"], "%+.3f" % r["whs_ns"],
                     f_opt(r.get("int_wns_ns"), "%+.3f"),
                     f_opt(r.get("int_fmax_est_mhz"), "%.1f"),
                     "%d / %d" % (r["fail_endpoints"], r["non_out_fail_endpoints"]),
                     r.get("in_delay_missing", "n/a"),
                     r["lut"], r["lut_mem"], r["ff"], r["dsp"], r["bram_tile"],
                     r["p_total_w"], r["p_dynamic_w"],
                     "MET" if r["ok"] else "VIOLATED"]
                    for r in rows if "wns_ns" in r]),
          "变体说明：\n"] + ["- `%s`：%s" % (r["variant"], r["desc"]) for r in rows]
    with open(os.path.join(RES_DIR, "synth_summary.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", default="", help="comma separated variant names")
    ap.add_argument("--all", action="store_true", help="every variant incl. no-DSP, Fmax and v2")
    ap.add_argument("--jobs", type=int, default=3)
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--collect", action="store_true")
    a = ap.parse_args()
    if a.list:
        for k, v in VARIANTS.items():
            print("%-20s period=%.1f generics=%s max_dsp=%d  %s" % (k, v[0], v[1], v[2], v[3]))
        return
    names = a.only.split(",") if a.only else (list(VARIANTS) if a.all else DEFAULT_SET)
    for n in names:
        if n not in VARIANTS:
            sys.exit("unknown variant: " + n)
    rcs = {}
    if not a.collect:
        ver, build = vivado_version()
        log("part=%s vivado=%s (SW Build %s, from `vivado -version`) running %s (%d parallel jobs)" % (
            PART, ver, build, names, a.jobs))
        with ThreadPoolExecutor(max_workers=a.jobs) as ex:
            for name, rc, sec in ex.map(run_variant, names):
                rcs[name] = rc
    rows = [collect(n) for n in VARIANTS if os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    write_summary(rows)
    bad = False
    for r in rows:
        if r["variant"] in names:
            int_s = ("%+.3f" % r["int_wns_ns"]) if r.get("int_wns_ns") != "" else "n/a"
            log("%-18s T=%.2fns OOC_WNS=%+.3f INT_WNS=%s WHS=%+.3f LUT=%s FF=%s DSP=%s P=%sW (dyn %sW) %s" % (
                r["variant"], r["period_ns"], r["wns_ns"], int_s, r["whs_ns"], r["lut"], r["ff"], r["dsp"],
                r["p_total_w"], r["p_dynamic_w"], "MET" if r["ok"] else "VIOLATED"))
    missing = [n for n in names if not os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    if missing:
        log("FAILED variants (no summary.txt): %s" % missing)
        bad = True
    bad_rc = [n for n, rc in rcs.items() if rc != 0]
    if bad_rc:
        log("FAILED variants (non-zero rc or input-delay check): %s" % bad_rc)
        bad = True
    sel = [r for r in rows if r["variant"] in names and "wns_ns" in r]
    unconstrained = [r["variant"] for r in sel if not r.get("constraint_ok")]
    if unconstrained:
        log("FAILED variants (input/output delay, ERROR or CRITICAL WARNING): %s" % unconstrained)
        bad = True
    slack_bad = [r["variant"] for r in sel if r["variant"] in MUST_MET and not r["ok"]]
    if slack_bad:
        log("FAILED variants (must-meet timing): %s" % slack_bad)
        bad = True
    no_manifest = [r["variant"] for r in sel if not r["manifest_ok"]]
    if no_manifest:
        log("FAILED variants (build_manifest.json missing or not matching the files in syn/): %s" % no_manifest)
        bad = True
    tools = sorted({(r["vivado_ver"], r["vivado_build"], r.get("part")) for r in sel})
    if len(tools) != 1 or tools[0][0] is None:
        log("FAILED: tool banner / part not unique across variants: %s" % tools)
        bad = True
    digests = sorted({r["rtl_digest"] for r in sel})
    if len(digests) != 1:
        log("FAILED: variants were built from different RTL snapshots: %s" % digests)
        bad = True
    log("summary -> results/synth_summary.md")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
