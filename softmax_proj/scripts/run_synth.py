#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_synth.py —— 一条命令跑 Vivado 2019.2 综合 + 实现（OOC），并汇总资源/时序/功耗。

  python scripts/run_synth.py                 # 默认：主设计 full @5ns + 各单路线变体
  python scripts/run_synth.py --only full     # 只跑主设计
  python scripts/run_synth.py --list          # 列出全部变体
  python scripts/run_synth.py --collect       # 不跑工具，只重新汇总 syn/*/ 的报告

每个变体的全部日志/报告保留在 syn/<variant>/（vivado.log、util_*.rpt、timing_*.rpt、power.rpt）。
汇总：results/synth_summary.csv / synth_summary.md
"""
import argparse
import csv
import os
import re
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

from common import RES_DIR, ROOT, SYN_DIR, md_table, read_text, run_cmd, tool

PART = "xc7z020clg400-1"
IO_DELAY_FRAC = 0.2          # external delay budget on every port = 20 % of the clock period

# name -> (period_ns, generics, max_dsp, description)
VARIANTS = {
    "full":       (5.0, [], -1, "主设计：PLA(h 运行时可配) + i-exp，全部运行时可配置"),
    "pla_h1":     (5.0, ["FIX_MODE=0", "FIX_H=0"], -1, "仅 PLA，h=1（16 段）"),
    "pla_h0p5":   (5.0, ["FIX_MODE=0", "FIX_H=1"], -1, "仅 PLA，h=0.5（32 段）"),
    "pla_h0p25":  (5.0, ["FIX_MODE=0", "FIX_H=2"], -1, "仅 PLA，h=0.25（64 段）"),
    "pla_h0p125": (5.0, ["FIX_MODE=0", "FIX_H=3"], -1, "仅 PLA，h=0.125（128 段）"),
    "iexp":       (5.0, ["FIX_MODE=1"], -1, "仅 i-exp（无 ROM）"),
    # bonus: main design + online single-pass base-2 softmax (cfg_mode = 3)
    "full_online": (5.0, ["EN_ONLINE=1"], -1, "主设计 + online 单 pass base-2 softmax（加分项，cfg_mode=3）"),
    # P1-3 attention-mask datapath / P1-4 mantissa-seed reciprocal (optional builds)
    "full_mask":   (5.0, ["EN_MASK=1"], -1, "主设计 + Attention Mask 数据通路（P1-3，s_axis_tuser，EN_MASK=1）"),
    "full_seed":   (5.0, ["SEED_LUT=1"], -1, "主设计 + 尾数种子倒数（P1-4，SEED_LUT=1，NR iters 1~2）"),
    "full_online_seed": (5.0, ["EN_ONLINE=1", "SEED_LUT=1"], -1, "online + 尾数种子倒数（P1-4，cfg_mode=3，iters=1~2）"),
    # LUT-only builds (no DSP48) for an apples-to-apples PLA vs i-exp area comparison
    "pla_h0p5_nodsp": (5.0, ["FIX_MODE=0", "FIX_H=1"], 0, "仅 PLA h=0.5，禁用 DSP（纯 LUT 口径）"),
    "iexp_nodsp":     (5.0, ["FIX_MODE=1"], 0, "仅 i-exp，禁用 DSP（纯 LUT 口径）"),
    # Fmax exploration of the main design
    "full_p4p0":  (4.0, [], -1, "主设计，约束 4.0 ns（250 MHz）"),
    "full_p3p5":  (3.5, [], -1, "主设计，约束 3.5 ns（285.7 MHz）"),
    "full_p3p0":  (3.0, [], -1, "主设计，约束 3.0 ns（333 MHz）"),
}
START_STAGGER_S = 25
_start_lock = threading.Lock()
_last_start = [0.0]

DEFAULT_SET = ["full", "pla_h1", "pla_h0p5", "pla_h0p25", "pla_h0p125", "iexp"]
# 200 MHz 验收变体。Fmax 探索和禁 DSP 变体允许违例，但不能没有输入约束。
MUST_MET = set(DEFAULT_SET + ["full_online", "full_mask", "full_seed", "full_online_seed"])


def log(msg):
    print("[synth %s] %s" % (time.strftime("%H:%M:%S"), msg), flush=True)


def run_variant(name):
    period, generics, max_dsp, _ = VARIANTS[name]
    outdir = os.path.join(SYN_DIR, name)
    os.makedirs(outdir, exist_ok=True)
    cmd = [tool("vivado"), "-mode", "batch", "-nojournal", "-log", os.path.join(outdir, "vivado.log"),
           "-source", os.path.join(ROOT, "scripts", "synth.tcl"),
           "-tclargs", outdir, str(period), PART, str(max_dsp), "%.3f" % (IO_DELAY_FRAC * period)] + generics
    # Parallel Vivado instances that start at the very same moment can fail with
    # "couldn't read file .../unimacro_verilog.tcl" (file sharing race on Windows, see
    # logs/failures/F2_*).  Starts are therefore staggered and a failed run is retried once.
    for attempt in (1, 2):
        with _start_lock:
            wait = _last_start[0] + START_STAGGER_S - time.time()
            if wait > 0:
                time.sleep(wait)
            _last_start[0] = time.time()
        if os.path.exists(os.path.join(outdir, "summary.txt")):
            os.remove(os.path.join(outdir, "summary.txt"))
        rc, sec = run_cmd(cmd, outdir, os.path.join(outdir, "run_stdout.log"))
        vl = read_text(os.path.join(outdir, "vivado.log")) if os.path.exists(os.path.join(outdir, "vivado.log")) else ""
        if re.search(r"Designutils 20-1307", vl) or re.search(r"^ERROR:", vl, re.M):
            log("%-15s constraint/error check failed (20-1307 or ERROR in vivado.log)" % name)
            rc = 1
        sp = os.path.join(outdir, "summary.txt")
        if os.path.exists(sp):
            kv = dict(line.strip().split("=", 1) for line in read_text(sp).splitlines() if "=" in line)
            miss = kv.get("input_delay_missing")
            if miss is None or miss != "0":
                log("%-15s input_delay_missing=%s (must be 0)" % (name, miss))
                rc = 1
        log("%-15s finished rc=%d in %.0fs%s" % (name, rc, sec, "" if attempt == 1 else " (retry)"))
        if rc == 0 and os.path.exists(sp):
            break
        if attempt == 1:
            keep = os.path.join(outdir, "vivado_failed_attempt1.log")
            if os.path.exists(os.path.join(outdir, "vivado.log")):
                os.replace(os.path.join(outdir, "vivado.log"), keep)
            log("%-15s FAILED, log kept as %s, retrying once" % (name, keep))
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
    r["period_ns"] = float(kv["period_ns"])
    r["wns_ns"] = float(kv["wns_ns"])
    r["whs_ns"] = float(kv["whs_ns"])
    r["fail_endpoints"] = int(kv["tns_failing_endpoints"])
    r["wns_logic_levels"] = kv.get("wns_logic_levels", "")
    r["wns_from"] = kv.get("wns_startpoint", "")
    r["wns_to"] = kv.get("wns_endpoint", "")
    # P0-2: the external I/O delay budget is 20% of the period, so it CHANGES with the
    # constraint.  1/(T-WNS) therefore mixes different io_delay budgets and must not be
    # quoted as a guaranteed Fmax (especially for the violated 3.5/3.0 ns builds).  We
    # only keep a slack-based estimate for MET variants, and report the real internal
    # (reg-to-reg) WNS separately for every variant.
    r["fmax_mhz"] = (1000.0 / (r["period_ns"] - r["wns_ns"])) if r["wns_ns"] >= 0 else None
    r["fmax_met_mhz"] = (1000.0 / r["period_ns"]) if r["wns_ns"] >= 0 else None
    def fget(key):
        v = kv.get(key, "")
        try:
            return float(v)
        except ValueError:
            return None
    r["int_wns_ns"] = fget("int_wns_ns")
    r["in_wns_ns"] = fget("in_wns_ns")
    r["out_wns_ns"] = fget("out_wns_ns")
    r["int_from"] = kv.get("int_startpoint", "")
    r["int_to"] = kv.get("int_endpoint", "")
    r["int_levels"] = kv.get("int_logic_levels", "")
    r["int_delay"] = kv.get("int_datapath_delay", "")
    def iget(key):
        try:
            return int(kv.get(key, ""))
        except ValueError:
            return None
    r["fail_int"] = iget("fail_int_endpoints")
    r["fail_in"] = iget("fail_in_endpoints")
    r["fail_out"] = iget("fail_out_endpoints")
    fo = r["fail_out"]
    r["fail_nonout"] = (r["fail_endpoints"] - fo) if fo is not None else None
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
    r["crit_warnings"] = len(re.findall(r"^CRITICAL WARNING", vl, re.M))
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
    # Historical variants without the field stay "n/a": their WNS is internal/output
    # only and must not be quoted as full-interface timing.
    r["constraint_ok"] = (r["in_delay_missing"] == "0" and r["out_delay_missing"] == 0
                          and r["crit_warnings"] == 0 and r["errors"] == 0
                          and "Designutils 20-1307" not in vl)
    r["ok"] = (r["wns_ns"] >= 0 and r["whs_ns"] >= 0 and r["errors"] == 0 and r["constraint_ok"])
    return r


def write_summary(rows):
    os.makedirs(RES_DIR, exist_ok=True)
    keys = ["variant", "desc", "generics", "max_dsp", "period_ns", "wns_ns", "whs_ns", "fail_endpoints",
            "fail_int", "fail_in", "fail_out", "fail_nonout", "int_wns_ns", "in_wns_ns", "out_wns_ns",
            "int_from", "int_to", "int_levels", "int_delay", "fmax_mhz", "fmax_met_mhz",
            "lut", "lut_logic", "lut_mem", "ff", "dsp", "bram_tile", "f7", "f8", "carry4", "slice",
            "p_total_w", "p_dynamic_w", "p_static_w", "p_confidence", "wns_logic_levels", "wns_from", "wns_to",
            "crit_warnings", "errors", "in_delay_missing", "out_delay_missing", "constraint_ok", "ok"]
    with open(os.path.join(RES_DIR, "synth_summary.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
        wr.writeheader()
        for r in rows:
            wr.writerow(r)

    def f3(v):
        return "—" if v is None else "%+.3f" % v

    def f1(v):
        return "—" if v is None else "%.1f" % v

    # highest constrained frequency that actually passed timing among the main-design builds
    met_full = [r for r in rows if r["variant"].startswith("full") and r.get("ok") and "period_ns" in r]
    best = min(met_full, key=lambda r: r["period_ns"]) if met_full else None
    md = ["# 综合/实现汇总（自动生成：scripts/run_synth.py）\n",
          "器件 %s，Vivado 2019.2，out-of-context 综合 + 布局布线。非时钟输入的建立时间与全部输出的外部延迟预算 = 时钟周期的 %d%%（**随周期联动**：5 ns→1.0 ns，3 ns→0.6 ns）。输入 delay 用显式端口列表施加（本机 Vivado 不能使用 remove_from_collection）。输入 hold 设 false_path，**仅为 OOC 阶段豁免**（虚拟时钟 0 源延迟对片内约 1.7 ns 插入延迟的虚假 hold），不等价于板级/系统集成后的输入 hold 签核；集成到共享时钟树后须重新签核 I/O hold/setup。功耗为 report_power 向量无关估算。\n" % (PART, int(100 * IO_DELAY_FRAC)),
          "“输入delay缺失”为 0 才表示该次构建的接口时序已闭合；n/a 是修复前的旧产物。**片内 WNS** 是布线后 reg-to-reg 路径组的独立 WNS（`timing_paths_reg2reg.rpt`），与输入/输出边界路径分列；“非输出违例端点”= 总违例端点 − 输出端口违例端点，即片内 reg-to-reg 或输入到寄存器的违例数。\n",
          "**Fmax 口径（P0-2）**：外部延迟预算随周期变化，故 `1/(T−WNS)` 的折算混合了不同 io_delay 预算，**不能当作保证频率**，尤其不能用 3.5/3.0 ns 的违例值反推高频。下表“通过频点”= 1000/约束周期（仅时序满足时给出），是实测通过的约束频点；违例变体不给通过频点，改列其真实片内 WNS。" +
          ("当前 OOC 约束下已通过的最高实测频点为 **%.0f MHz**（%s，%.1f ns，WNS=%+.3f ns）。" % (1000.0 / best["period_ns"], best["variant"], best["period_ns"], best["wns_ns"]) if best else "") + "\n",
          md_table(["变体", "约束(ns)", "通过频点(MHz)", "WNS(ns)", "片内WNS(ns)", "WHS(ns)", "违例端点(总)", "非输出违例", "输入delay缺失",
                    "LUT", "其中LUTRAM", "FF", "DSP", "BRAM", "总功耗(W)", "动态(W)", "静态(W)", "时序"],
                   [[r["variant"], r.get("period_ns"), f1(r.get("fmax_met_mhz")), "%.3f" % r["wns_ns"], f3(r.get("int_wns_ns")),
                     "%.3f" % r["whs_ns"], r["fail_endpoints"],
                     "—" if r.get("fail_nonout") is None else r["fail_nonout"],
                     r.get("in_delay_missing", "n/a"),
                     r["lut"], r["lut_mem"], r["ff"], r["dsp"], r["bram_tile"],
                     r["p_total_w"], r["p_dynamic_w"], r["p_static_w"],
                     "MET" if r["ok"] else ("内部MET" if r["wns_ns"] >= 0 and r["whs_ns"] >= 0 else "VIOLATED")]
                    for r in rows if "wns_ns" in r]),
          "布线后片内（reg-to-reg）最差路径（P0-2 独立报告，`syn/<变体>/timing_paths_reg2reg.rpt`）：\n",
          md_table(["变体", "片内WNS(ns)", "起点", "终点", "逻辑级数", "数据路径(ns)"],
                   [[r["variant"], f3(r.get("int_wns_ns")), r.get("int_from", ""), r.get("int_to", ""),
                     r.get("int_levels", ""), r.get("int_delay", "")] for r in rows if "wns_ns" in r]),
          "变体说明：\n"] + ["- `%s`：%s" % (r["variant"], r["desc"]) for r in rows]
    with open(os.path.join(RES_DIR, "synth_summary.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", default="", help="comma separated variant names")
    ap.add_argument("--all", action="store_true", help="every variant incl. no-DSP and Fmax exploration")
    ap.add_argument("--jobs", type=int, default=3)
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--collect", action="store_true")
    a = ap.parse_args()
    if a.list:
        for k, v in VARIANTS.items():
            print("%-16s period=%.1f generics=%s max_dsp=%d  %s" % (k, v[0], v[1], v[2], v[3]))
        return
    names = a.only.split(",") if a.only else (list(VARIANTS) if a.all else DEFAULT_SET)
    for n in names:
        if n not in VARIANTS:
            sys.exit("unknown variant: " + n)
    rcs = {}
    if not a.collect:
        log("running %s (%d parallel jobs)" % (names, a.jobs))
        with ThreadPoolExecutor(max_workers=a.jobs) as ex:
            for name, rc, sec in ex.map(run_variant, names):
                rcs[name] = rc
    # summary always covers every variant that has results on disk
    rows = [collect(n) for n in VARIANTS if os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    write_summary(rows)
    bad = False
    for r in rows:
        if r["variant"] in names:
            fm = r.get("fmax_met_mhz")
            log("%-15s T=%.2fns WNS=%+.3f intWNS=%s WHS=%+.3f pass=%s LUT=%s FF=%s DSP=%s BRAM=%s P=%sW (dyn %sW) %s" % (
                r["variant"], r["period_ns"], r["wns_ns"],
                "—" if r.get("int_wns_ns") is None else "%+.3f" % r["int_wns_ns"], r["whs_ns"],
                "—" if fm is None else "%.0fMHz" % fm, r["lut"], r["ff"], r["dsp"],
                r["bram_tile"], r["p_total_w"], r["p_dynamic_w"], "MET" if r["ok"] else "VIOLATED"))
    missing = [n for n in names if not os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    if missing:
        log("FAILED variants (no summary.txt, see syn/<name>/vivado.log): %s" % missing)
        bad = True
    bad_rc = [n for n, rc in rcs.items() if rc != 0]
    if bad_rc:
        log("FAILED variants (non-zero rc or input-delay check): %s" % bad_rc)
        bad = True
    unconstrained = [r["variant"] for r in rows if r["variant"] in names and not r.get("constraint_ok")]
    if unconstrained and not a.collect:
        log("FAILED variants (input/output delay or CRITICAL WARNING): %s" % unconstrained)
        bad = True
    slack_bad = [r["variant"] for r in rows if r["variant"] in names and r["variant"] in MUST_MET
                 and "wns_ns" in r and (r["wns_ns"] < 0 or r["whs_ns"] < 0 or int(r["fail_endpoints"]) > 0)]
    if slack_bad and not a.collect:
        log("FAILED variants (must-meet timing, negative slack or failing endpoints): %s" % slack_bad)
        bad = True
    log("summary -> results/synth_summary.md")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
