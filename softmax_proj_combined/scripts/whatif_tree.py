#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
whatif_tree.py —— “按字面实现归约树”的代价实验（仅综合，不属于加速器本体）。

资料包 §5.1 的 max_tree / sum_tree 写的是 log2N 级、约 N/2 个比较器/加法器的树。
本设计的输入是 8 bit 串行 AXI4-Stream（1 元素/拍），树没有并行数据可用，因此实际实现
把归约折叠到时间上（softmax_max：1 个比较器；acc：1 个加法器）。本脚本把字面的
“寄存器缓冲 + 逐级插寄存器的二叉归约树”（whatif/reduce_tree.v）单独综合，
给出 N=256 时的资源，作为该取舍的定量依据。
输出：results/whatif_tree.md / .csv，日志在 syn/whatif_*/
"""
import csv
import os
import re
import sys
import time

from common import FPGA_PART, RES_DIR, ROOT, SYN_DIR, md_table, read_csv, read_text, run_cmd, tool

CASES = [("whatif_max_tree", 256, 8, 0, "max_tree：256×8b 寄存器缓冲 + 8 级比较树"),
         ("whatif_sum_tree", 256, 17, 1, "sum_tree：256×17b 寄存器缓冲 + 8 级加法树")]


def main():
    rows = []
    failed = False
    for name, n, w, op, desc in CASES:
        outdir = os.path.join(SYN_DIR, name)
        os.makedirs(outdir, exist_ok=True)
        if "--collect" not in sys.argv:
            rc, sec = run_cmd([tool("vivado"), "-mode", "batch", "-nojournal", "-log", os.path.join(outdir, "vivado.log"),
                               "-source", os.path.join(ROOT, "scripts", "whatif_tree.tcl"),
                               "-tclargs", outdir, str(n), str(w), str(op), FPGA_PART], outdir, os.path.join(outdir, "run_stdout.log"))
            print("[whatif %s] %s rc=%d %.0fs" % (time.strftime("%H:%M:%S"), name, rc, sec), flush=True)
            vl = read_text(os.path.join(outdir, "vivado.log"))
            if rc != 0 or re.search(r"^ERROR:", vl, re.M) or re.search(r"^CRITICAL WARNING", vl, re.M):
                print("[whatif] %s failed (rc/ERROR/CRITICAL WARNING)" % name, flush=True)
                failed = True
        rpt = os.path.join(outdir, "util_synth.rpt")
        if not os.path.exists(rpt):
            print("[whatif] missing %s" % rpt, flush=True)
            failed = True
            continue
        u = read_text(rpt)

        def grab(pat):
            m = re.search(r"\|\s*" + pat + r"\s*\|\s*([\d,]+)\s*\|", u)
            return int(m.group(1).replace(",", "")) if m else None
        rows.append(dict(case=name, desc=desc, n=n, w=w, lut=grab("Slice LUTs\\*?"), ff=grab("Slice Registers"),
                         f7=grab("F7 Muxes"), f8=grab("F8 Muxes")))
    if not rows:
        print("[whatif] no utilization rows", flush=True)
        sys.exit(1)
    with open(os.path.join(RES_DIR, "whatif_tree.csv"), "w", encoding="utf-8", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        wr.writeheader()
        wr.writerows(rows)
    full = {r["variant"]: r for r in read_csv(os.path.join(RES_DIR, "synth_summary.csv"))}.get("full", {})
    md = ["# 归约树“字面实现”的代价（自动生成：scripts/whatif_tree.py，仅综合后资源）\n",
          md_table(["实验", "N", "位宽", "LUT", "FF", "说明"],
                   [[r["case"], r["n"], r["w"], r["lut"], r["ff"], r["desc"]] for r in rows]),
          "对照：本设计整机（含 in_buf、两条 exp 路线、倒数、FIFO）实现后为 %s LUT / %s FF；" % (full.get("lut", "?"), full.get("ff", "?")),
          "其中流式 max 仅 1 个 8 bit 比较器 + 8 个触发器，流式求和仅 1 个 25 bit 加法器。\n"]
    with open(os.path.join(RES_DIR, "whatif_tree.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(md) + "\n")
    for r in rows:
        print("[whatif] %-16s LUT=%s FF=%s" % (r["case"], r["lut"], r["ff"]))
        if r["lut"] is None or r["ff"] is None:
            failed = True
    if failed:
        sys.exit(1)


if __name__ == "__main__":
    main()
