#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
run_all.py —— 依次执行全部复现步骤（每步的标准输出保存到 logs/run_all_<step>.log）。

  python scripts/run_all.py                    # 全部步骤
  python scripts/run_all.py --skip synth,power # 跳过若干步骤（例如综合结果已存在）
  python scripts/run_all.py --only report      # 只执行某几步

步骤：
  regression  仿真回归（单元 + 顶层全配置）与误差/覆盖率/cycles 汇总
  synth       Vivado 综合 + 实现（全部变体）
  power       布线后网表门级仿真 + SAIF 标注功耗
  whatif      归约树“字面实现”的综合代价实验
  baseline    CPU 基线
  sweep       h / iters 设计空间扫描 + RTL 关键点复核 + Pareto 图
  online_eval 加分项 online 单 pass 的定点误差单独评估
  limitations 遗留精度指标根因定位 + 输出和余数吸收修正验证 + 严格 top-1 方案评估（不改 RTL/golden）
  tables      性能/能效/对比表与图
  figs        框图、FSM 图、波形图
  report      生成 report/report.md 与 report/report.docx，随后生成同批证据清单 results/manifest.json

完整运行（不带 --only/--skip）结束后，把 report.md / report.docx / report_values.json / manifest.json 的
SHA-256 写入 logs/run_all_final.log，使最后一次文档生成被全流程日志封存。
"""
import argparse
import hashlib
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
S = os.path.join(ROOT, "scripts")
POWER_VARIANTS = ["full", "full_online", "pla_h0p125", "v2_direct_seed2", "v2_direct_mask", "v2_online_nat",
                  "v2_online_nat_mask", "v2_full", "v2_direct_top1", "v2_online_nat_top1"]
STEPS = [
    ("regression", [["run_regression.py"]]),
    ("synth", [["run_synth.py", "--all"]]),
    ("xdev", [["cross_device_check.py"]]),
    ("power", [["run_power.py", "--variant", v] for v in POWER_VARIANTS]),
    ("whatif", [["whatif_tree.py"]]),
    ("baseline", [["baseline_cpu.py"]]),
    ("sweep", [["run_sweep.py"]]),
    ("online_eval", [["online_eval.py"]]),
    ("limitations", [["analyze_limitations.py"], ["top1_eval.py"], ["verify_bounds.py"]]),
    ("tables", [["make_tables.py"]]),
    ("figs", [["plot_arch.py"], ["plot_wave.py"]]),
    ("report", [["build_report.py"], ["make_manifest.py"]]),
]
SEALED = ["report/report.md", "report/report.docx", "results/report_values.json", "results/manifest.json"]


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--skip", default="")
    ap.add_argument("--only", default="")
    ap.add_argument("--keep-going", action="store_true", help="keep later steps after a failure")
    a = ap.parse_args()
    skip = set(filter(None, a.skip.split(",")))
    only = set(filter(None, a.only.split(",")))
    os.makedirs(os.path.join(ROOT, "logs"), exist_ok=True)
    failed = []
    ran = []
    ran_names = []
    for name, cmds in STEPS:
        if name in skip or (only and name not in only):
            continue
        t0 = time.time()
        rc = 0
        with open(os.path.join(ROOT, "logs", "run_all_%s.log" % name), "w", encoding="utf-8", errors="replace") as f:
            for c in cmds:
                rc_c = subprocess.run([sys.executable, os.path.join(S, c[0])] + c[1:], cwd=ROOT, stdout=f,
                                      stderr=subprocess.STDOUT).returncode
                rc |= rc_c
                if rc_c != 0 and name in ("limitations", "report"):
                    break                   # a later command of these steps must not run on a failed one
        status = "OK" if rc == 0 else "FAILED rc=%d" % rc
        line = "[run_all %s] %-10s %s  (%.0fs)  log: logs/run_all_%s.log" % (
            time.strftime("%H:%M:%S"), name, status, time.time() - t0, name)
        print(line, flush=True)
        ran.append(line)
        ran_names.append(name)
        if rc != 0:
            failed.append(name)
            if not a.keep_going:
                break
    summary = "failed steps: %s" % (failed or "none")
    print("[run_all] done, " + summary)
    # A partial --only/--skip run must not replace the full-flow evidence log.
    full_run = not (a.only or a.skip)
    final_name = "run_all_final.log" if full_run else "run_all_last.log"
    final = os.path.join(ROOT, "logs", final_name)
    seal = []
    for rel in SEALED:
        p = os.path.join(ROOT, rel)
        if os.path.exists(p):
            seal.append("%s  %s  (%d bytes, mtime %s)" % (
                sha256_file(p), rel, os.path.getsize(p),
                time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(p)))))
        else:
            seal.append("MISSING  %s" % rel)
    if full_run and not failed and any(s.startswith("MISSING") for s in seal):
        failed.append("seal")
        summary = "failed steps: %s" % failed
        print("[run_all] sealed artifacts missing, " + summary)
    with open(final, "w", encoding="utf-8", newline="\n") as f:
        f.write("run_all finished %s\n%s\n" % (time.strftime("%Y-%m-%d %H:%M:%S"), summary))
        f.write("steps run: %d of %d (%s)\n\n" % (len(ran_names), len(STEPS), "full run" if full_run else "partial run"))
        f.write("===== sealed artifacts (sha256, taken after the last step%s) =====\n" %
                ("" if full_run and not failed else "; NOT a clean full run"))
        f.write("\n".join(seal) + "\n\n")
        f.write("\n".join(ran) + "\n")
        for name in ran_names:
            path = os.path.join(ROOT, "logs", "run_all_%s.log" % name)
            f.write("\n===== %s =====\n" % name)
            if not os.path.exists(path) or os.path.getsize(path) == 0:
                f.write("<empty log>\n")
                continue
            with open(path, "r", encoding="utf-8", errors="replace") as src:
                text = src.read()
            f.write(text)
            if text and not text.endswith("\n"):
                f.write("\n")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
