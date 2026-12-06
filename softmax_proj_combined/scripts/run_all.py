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
  limitations 遗留精度指标根因定位 + 输出和余数吸收修正验证（不改 RTL/golden）
  tables      性能/能效/对比表与图
  figs        框图、FSM 图、波形图
  report      生成 report/report.md 与 report/report.docx
"""
import argparse
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
S = os.path.join(ROOT, "scripts")
STEPS = [
    ("regression", [["run_regression.py"]]),
    ("synth", [["run_synth.py", "--all"]]),
    ("power", [["run_power.py"], ["run_power.py", "--variant", "full_online"],
               ["run_power.py", "--variant", "v2_direct_seed2"],
               ["run_power.py", "--variant", "v2_direct_mask"],
               ["run_power.py", "--variant", "v2_online_nat"],
               ["run_power.py", "--variant", "v2_online_nat_mask"],
               ["run_power.py", "--variant", "v2_full"]]),
    ("whatif", [["whatif_tree.py"]]),
    ("baseline", [["baseline_cpu.py"]]),
    ("sweep", [["run_sweep.py"]]),
    ("online_eval", [["online_eval.py"]]),
    ("limitations", [["analyze_limitations.py"]]),
    ("tables", [["make_tables.py"]]),
    ("figs", [["plot_arch.py"], ["plot_wave.py"]]),
    ("report", [["build_report.py"]]),
]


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
                rc |= subprocess.run([sys.executable, os.path.join(S, c[0])] + c[1:], cwd=ROOT, stdout=f,
                                     stderr=subprocess.STDOUT).returncode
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
    final_name = "run_all_final.log" if not (a.only or a.skip) else "run_all_last.log"
    final = os.path.join(ROOT, "logs", final_name)
    with open(final, "w", encoding="utf-8", newline="\n") as f:
        f.write("run_all finished %s\n%s\n\n" % (time.strftime("%Y-%m-%d %H:%M:%S"), summary))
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
