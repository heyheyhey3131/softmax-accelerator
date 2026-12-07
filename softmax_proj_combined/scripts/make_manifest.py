#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
make_manifest.py —— 生成同批证据清单 results/manifest.json，并交叉核对各步骤用的是同一份源文件与同一工具。

记录：源 RTL/TB/model/scripts/whatif 哈希、golden_model.py 与课程资料包原件的比对、工具版本（取自工具日志头）、
器件、每个综合变体的 generics / 输入源摘要 / DCP / 网表哈希（syn/<变体>/build_manifest.json）、
每个 SAIF 负载的 DCP / 网表 / SAIF 哈希与周期、回归原始输出哈希、results 与报告文件哈希、时间戳。
核对（任一失败以非零码退出）：
  回归时的 rtl/tb/model 哈希 == 当前源文件；每个变体的 RTL 摘要 == 当前 rtl/ 且产物哈希与磁盘一致；
  每个 SAIF 负载记录的 DCP/网表 == 该变体 build_manifest，SAIF 文件哈希与磁盘一致；
  regression_hashes.txt 与磁盘上的 stim/rtl_out/sim.log 一致；回归、综合、功耗三处工具头版本相同。
"""
import json
import os
import subprocess
import sys
import time

from common import (FPGA_PART, RES_DIR, ROOT, RTL_DIR, SIM_DIR, SYN_DIR, digest_of, read_csv, read_text, sha256_dir,
                    sha256_file, source_hashes)
import run_power
import run_synth

REPORT_DIR = os.path.join(ROOT, "report")


def git(*args):
    try:
        return subprocess.run(["git"] + list(args), cwd=ROOT, capture_output=True, text=True, timeout=60).stdout.strip()
    except Exception:
        return ""


def main():
    problems = []

    def check(cond, msg):
        if not cond:
            problems.append(msg)

    src = source_hashes()
    rtl_digest = digest_of(sha256_dir(RTL_DIR, (".v",)))
    man = dict(generated=time.strftime("%Y-%m-%d %H:%M:%S"), project=os.path.basename(ROOT), part=FPGA_PART,
               git_head=git("rev-parse", "HEAD"), sources=src, rtl_digest=rtl_digest)

    # ---- golden model vs the course package original
    g_here = sha256_file(os.path.join(ROOT, "model", "golden_model.py"))
    orig = os.path.join(os.path.dirname(ROOT), "题13_资料包", "golden_model.py")
    man["golden_model"] = dict(sha256=g_here, course_package_sha256=(sha256_file(orig) if os.path.exists(orig) else None))
    if os.path.exists(orig):
        check(man["golden_model"]["course_package_sha256"] == g_here, "model/golden_model.py differs from the course package")

    # ---- regression
    with open(os.path.join(RES_DIR, "regression.json"), "r", encoding="utf-8") as f:
        reg = json.load(f)
    check(reg.get("ok") and not reg.get("quick") and not reg.get("partial"), "regression.json is not a passing full run")
    check(reg.get("src_hashes") == {k: src[k] for k in ("rtl", "tb", "model")},
          "regression was run on different rtl/tb/model sources")
    entries = {}
    for line in read_text(os.path.join(RES_DIR, "regression_hashes.txt")).splitlines():
        if line and not line.startswith("#"):
            h, rel = line.split(None, 1)
            entries[rel.strip()] = h
            p = os.path.join(ROOT, rel.strip())
            check(os.path.exists(p) and sha256_file(p) == h, "regression hash mismatch: " + rel.strip())
    check(len(entries) == 3 * len(reg["groups"]), "regression_hashes.txt does not cover every group")
    man["regression"] = dict(time=reg["time"], vectors=reg["vectors"], elems=reg["elems"],
                             groups=[dict(name=g["name"], generics=g["generics"], vectors=g["vectors"])
                                     for g in reg["groups"]],
                             raw_output_hashes=entries)
    tools = {("xsim", reg.get("vivado_ver"), reg.get("vivado_build"))}

    # ---- synthesis variants
    syn = {}
    for name, (period, generics, max_dsp, _) in run_synth.VARIANTS.items():
        mp = os.path.join(SYN_DIR, name, "build_manifest.json")
        if not os.path.exists(mp):
            check(False, "syn/%s/build_manifest.json missing" % name)
            continue
        with open(mp, "r", encoding="utf-8") as f:
            b = json.load(f)
        check(b["inputs"]["rtl_digest"] == rtl_digest and b.get("inputs_unchanged") is True,
              "syn/%s was built from a different RTL snapshot" % name)
        check(b["generics"] == generics and b["part"] == FPGA_PART and float(b["period_ns"]) == period,
              "syn/%s was built with other generics / part / period" % name)
        for fn, h in b["outputs"].items():
            p = os.path.join(SYN_DIR, name, fn)
            check(os.path.exists(p) and sha256_file(p) == h, "syn/%s/%s changed after the build" % (name, fn))
        tools.add(("vivado", b.get("vivado_version"), b.get("vivado_build")))
        syn[name] = dict(generics=generics, period_ns=period, part=b["part"], started=b["started"], finished=b["finished"],
                         vivado_version=b.get("vivado_version"), vivado_build=b.get("vivado_build"),
                         rtl_digest=b["inputs"]["rtl_digest"], synth_tcl_sha256=b["inputs"]["synth_tcl"],
                         dcp_sha256=b["outputs"].get("post_route.dcp"),
                         post_synth_dcp_sha256=b["outputs"].get("post_synth.dcp"),
                         netlist_sha256=b["outputs"].get("softmax_top_funcsim.v"),
                         report_sha256={k: v for k, v in b["outputs"].items() if k.endswith((".rpt", ".txt", ".log"))})
    man["synth"] = syn

    # ---- SAIF workloads
    power = {}
    for variant, wls in run_power.VARIANT_WORKLOADS.items():
        rows = {r["workload"]: r for r in read_csv(os.path.join(RES_DIR, run_power.csv_stem(variant) + ".csv"))}
        for wl in wls:
            r = rows.get(wl)
            if r is None:
                check(False, "SAIF workload %s missing" % wl)
                continue
            sv = syn.get(variant, {})
            check(r.get("ok") == "True", "SAIF workload %s did not pass its gate" % wl)
            check(r.get("dcp_sha256") == sv.get("dcp_sha256") and r.get("netlist_sha256") == sv.get("netlist_sha256"),
                  "SAIF workload %s was not measured on the current syn/%s checkpoint" % (wl, variant))
            saif = os.path.join(SIM_DIR, "gate_" + variant, wl + ".saif")
            check(os.path.exists(saif) and sha256_file(saif) == r.get("saif_sha256"), "SAIF file of %s changed" % wl)
            rpt = os.path.join(SIM_DIR, "gate_" + variant, "power_%s.rpt" % wl)
            glog = os.path.join(SIM_DIR, "gate_" + variant, wl + "_sim.log")
            tools.add(("vivado", r.get("vivado_ver"), r.get("vivado_build")))
            power[wl] = dict(variant=variant, n=int(r["n"]), iters=int(r["iters"]), mask=int(r["mask"]),
                             top1=int(r["top1"]), frames=int(r["frames"]), lat_min=r["lat_min"], lat_max=r["lat_max"],
                             per_min=r["per_min"], per_max=r["per_max"], p_total_w=r["p_total_w"],
                             p_dynamic_w=r["p_dynamic_w"], p_static_w=r["p_static_w"], saif_matched=r["saif_matched"],
                             dcp_sha256=r["dcp_sha256"], netlist_sha256=r["netlist_sha256"],
                             saif_sha256=r["saif_sha256"],
                             power_rpt_sha256=(sha256_file(rpt) if os.path.exists(rpt) else None),
                             gate_log_sha256=(sha256_file(glog) if os.path.exists(glog) else None))
    man["power"] = power

    # ---- formal bounds & cross-device check
    fb_path = os.path.join(RES_DIR, "formal_bounds.json")
    check(os.path.exists(fb_path), "results/formal_bounds.json missing")
    if os.path.exists(fb_path):
        fb = json.load(open(fb_path, encoding="utf-8"))
        check(fb.get("top1_independent_rtl", {}).get("available") is True,
              "independent axiom-level RTL check did not run on sim/top_top1_*")
        man["formal_bounds"] = dict(denominators_scanned=fb.get("denominators_scanned"),
                                    top1_rtl_frames=fb.get("top1_independent_rtl", {}).get("frames"),
                                    top1_rtl_elems=fb.get("top1_independent_rtl", {}).get("elems"))

    xd_path = os.path.join(RES_DIR, "cross_device.json")
    check(os.path.exists(xd_path), "results/cross_device.json missing")
    if os.path.exists(xd_path):
        xd = json.load(open(xd_path, encoding="utf-8"))
        check(xd.get("rtl_digest") == rtl_digest, "cross_device.json was built from a different RTL snapshot")
        tools.add(("vivado", xd.get("vivado_ver"), xd.get("vivado_build")))
        man["cross_device"] = dict(part=xd.get("part"), variants=len(xd.get("rows", [])),
                                   rtl_digest=xd.get("rtl_digest"))

    # ---- tool versions: one version / build everywhere
    vers = {(v, b) for _, v, b in tools}
    check(len(vers) == 1 and None not in next(iter(vers)), "tool banners are not identical across steps: %s" % sorted(tools, key=str))
    man["tools"] = dict(vivado_version=next(iter(vers))[0] if len(vers) == 1 else None,
                        vivado_build=next(iter(vers))[1] if len(vers) == 1 else None,
                        source="banners of sim/top_*/sim.log, syn/*/vivado.log, sim/gate_*/*_vivado.log",
                        python=sys.version.split()[0])

    # ---- results, figures, report
    man["results"] = {n: h for n, h in sha256_dir(RES_DIR, (".csv", ".json", ".md", ".txt")).items() if n != "manifest.json"}
    man["figs"] = sha256_dir(os.path.join(REPORT_DIR, "figs"), (".png",))
    man["report"] = {n: sha256_file(os.path.join(REPORT_DIR, n))
                     for n in ("report.md", "report.docx", "report_template.md", "members.json")
                     if os.path.exists(os.path.join(REPORT_DIR, n))}
    check("report.md" in man["report"] and "report.docx" in man["report"], "report.md / report.docx missing")
    man["consistency"] = dict(ok=not problems, problems=problems,
                              checks=["regression sources == current sources", "regression raw-output hashes",
                                      "every variant: RTL digest, generics, outputs unchanged",
                                      "every SAIF workload: DCP / netlist / SAIF hashes",
                                      "single tool version and build", "golden_model.py == course package"])
    with open(os.path.join(RES_DIR, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump(man, f, indent=1, ensure_ascii=False)
    print("[manifest] %d source files, %d variants, %d SAIF workloads, %d regression raw outputs, tool %s build %s -> "
          "results/manifest.json (%s)" % (sum(len(v) for v in src.values()), len(syn), len(power), len(entries),
                                           man["tools"]["vivado_version"], man["tools"]["vivado_build"],
                                           "consistent" if not problems else "INCONSISTENT"))
    for p in problems:
        print("[manifest] PROBLEM: " + p)
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main()
