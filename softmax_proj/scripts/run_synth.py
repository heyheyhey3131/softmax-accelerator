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
        log("%-15s finished rc=%d in %.0fs%s" % (name, rc, sec, "" if attempt == 1 else " (retry)"))
        if rc == 0 and os.path.exists(os.path.join(outdir, "summary.txt")):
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
    r["fmax_mhz"] = 1000.0 / (r["period_ns"] - r["wns_ns"])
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
    r["ok"] = (r["wns_ns"] >= 0 and r["whs_ns"] >= 0 and r["errors"] == 0)
    return r


def write_summary(rows):
    os.makedirs(RES_DIR, exist_ok=True)
    keys = ["variant", "desc", "generics", "max_dsp", "period_ns", "wns_ns", "whs_ns", "fail_endpoints", "fmax_mhz",
            "lut", "lut_logic", "lut_mem", "ff", "dsp", "bram_tile", "f7", "f8", "carry4", "slice",
            "p_total_w", "p_dynamic_w", "p_static_w", "p_confidence", "wns_logic_levels", "wns_from", "wns_to",
            "crit_warnings", "errors", "ok"]
    with open(os.path.join(RES_DIR, "synth_summary.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
        wr.writeheader()
        for r in rows:
            wr.writerow(r)
    md = ["# 综合/实现汇总（自动生成：scripts/run_synth.py）\n",
          "器件 %s，Vivado 2019.2，out-of-context 综合 + 布局布线；所有端口的外部延迟预算 = 时钟周期的 %d%%；功耗为 report_power 向量无关估算。\n" % (PART, int(100 * IO_DELAY_FRAC)),
          md_table(["变体", "约束(ns)", "WNS(ns)", "WHS(ns)", "违例端点", "Fmax(MHz)", "LUT", "其中LUTRAM", "FF", "DSP",
                    "BRAM", "总功耗(W)", "动态(W)", "静态(W)", "时序"],
                   [[r["variant"], r.get("period_ns"), "%.3f" % r["wns_ns"], "%.3f" % r["whs_ns"], r["fail_endpoints"],
                     "%.1f" % r["fmax_mhz"], r["lut"], r["lut_mem"], r["ff"], r["dsp"], r["bram_tile"],
                     r["p_total_w"], r["p_dynamic_w"], r["p_static_w"], "MET" if r["ok"] else "VIOLATED"]
                    for r in rows if "wns_ns" in r]),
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
    if not a.collect:
        log("running %s (%d parallel jobs)" % (names, a.jobs))
        with ThreadPoolExecutor(max_workers=a.jobs) as ex:
            list(ex.map(run_variant, names))
    # summary always covers every variant that has results on disk
    rows = [collect(n) for n in VARIANTS if os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    write_summary(rows)
    bad = False
    for r in rows:
        if r["variant"] in names:
            log("%-15s T=%.2fns WNS=%+.3f WHS=%+.3f Fmax=%.1fMHz LUT=%s FF=%s DSP=%s BRAM=%s P=%sW (dyn %sW) %s" % (
                r["variant"], r["period_ns"], r["wns_ns"], r["whs_ns"], r["fmax_mhz"], r["lut"], r["ff"], r["dsp"],
                r["bram_tile"], r["p_total_w"], r["p_dynamic_w"], "MET" if r["ok"] else "VIOLATED"))
    missing = [n for n in names if not os.path.exists(os.path.join(SYN_DIR, n, "summary.txt"))]
    if missing:
        log("FAILED variants (no summary.txt, see syn/<name>/vivado.log): %s" % missing)
        bad = True
    log("summary -> results/synth_summary.md")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
