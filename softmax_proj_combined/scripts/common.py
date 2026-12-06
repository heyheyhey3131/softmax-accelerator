#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Shared helpers: paths, Vivado/xsim command wrappers, small utilities."""
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RTL_DIR = os.path.join(ROOT, "rtl")
TB_DIR = os.path.join(ROOT, "tb")
SIM_DIR = os.path.join(ROOT, "sim")
SYN_DIR = os.path.join(ROOT, "syn")
RES_DIR = os.path.join(ROOT, "results")
LOG_DIR = os.path.join(ROOT, "logs")
MODEL_DIR = os.path.join(ROOT, "model")
FIG_DIR = os.path.join(ROOT, "report", "figs")

sys.path.insert(0, MODEL_DIR)

# Auto-detect Vivado bin; override with VIVADO_BIN environment variable
def _default_vivado_bin():
    for cand in (r"D:\Applications\Xilinx\Vivado\2019.2\bin",
                 r"E:\AMDDesignTools\2025.2\Vivado\bin"):
        if os.path.isdir(cand):
            return cand
    return r"D:\Applications\Xilinx\Vivado\2019.2\bin"

VIVADO_BIN = os.environ.get("VIVADO_BIN", _default_vivado_bin())
VIVADO_VER = "2019.2" if "2019.2" in VIVADO_BIN else ("2025.2" if "2025.2" in VIVADO_BIN else "Vivado")
# Target FPGA part (Zynq-7020 WebPACK, matching baseline softmax_proj);
# override with FPGA_PART environment variable if needed.
FPGA_PART = os.environ.get("FPGA_PART", "xc7z020clg400-1")


def part_family(part):
    p = (part or "").lower()
    if p.startswith("xc7z"):
        return "28 nm Zynq-7000 PL `-1`"
    if p.startswith("xc7a"):
        return "28 nm Artix-7 `-1`"
    return "Xilinx 7-Series `-1`"

RTL_FILES = [
    "softmax_in_buf.v", "softmax_max.v", "softmax_sub_clamp.v", "softmax_pla_rom.v",
    "softmax_exp_pla.v", "softmax_exp_iexp.v",
    "softmax_exp_lut_rom.v", "softmax_exp_lut.v",
    "softmax_exp_unit.v", "softmax_mul25.v",
    "softmax_recip_seed_rom.v", "softmax_recip.v",
    "softmax_requant.v", "softmax_out_fifo.v",
    "softmax_online_acc.v", "softmax_nat_rom.v", "softmax_online_nat.v",
    "softmax_top.v",
]


def tool(name):
    exe = os.path.join(VIVADO_BIN, name + (".bat" if os.name == "nt" else ""))
    if not os.path.exists(exe):
        raise FileNotFoundError("Vivado tool not found: %s (set VIVADO_BIN)" % exe)
    return exe


def cmdline(cmd):
    """Join an argument list into one command line.  The Vivado tools are .bat wrappers on
    Windows and cmd.exe treats '=' ',' ';' as argument separators, so such arguments
    (e.g. -testplusarg STIM=x, -generic_top FIX_H=1) must be quoted explicitly."""
    out = []
    for a in cmd:
        a = str(a)
        out.append('"%s"' % a if (a == "" or any(c in a for c in ' \t=,;')) else a)
    return " ".join(out)


def run_cmd(cmd, cwd, log_path, timeout=None):
    """Run a command, tee stdout+stderr into log_path, return (returncode, seconds)."""
    t0 = time.time()
    line = cmdline(cmd)
    with open(log_path, "w", encoding="utf-8", errors="replace") as f:
        f.write("# cmd: %s\n# cwd: %s\n" % (line, cwd))
        f.flush()
        p = subprocess.run(line if os.name == "nt" else cmd, cwd=cwd, stdout=f, stderr=subprocess.STDOUT,
                           timeout=timeout)
    return p.returncode, time.time() - t0


def xsim_build(workdir, top, sources, snapshot, generics=None, defines=None, log_prefix="build"):
    """xvlog + xelab.  Returns True on success."""
    os.makedirs(workdir, exist_ok=True)
    cmd = [tool("xvlog"), "--nolog"]
    for d in (defines or []):
        cmd += ["-d", d]
    cmd += sources
    rc, _ = run_cmd(cmd, workdir, os.path.join(workdir, log_prefix + "_xvlog.log"))
    if rc != 0:
        return False
    cmd = [tool("xelab"), "--nolog", "-timescale", "1ns/1ps", "-s", snapshot]
    for g in (generics or []):
        cmd += ["-generic_top", g]
    cmd += [top]
    rc, _ = run_cmd(cmd, workdir, os.path.join(workdir, log_prefix + "_xelab.log"))
    return rc == 0


def xsim_run(workdir, snapshot, plusargs, log_name, timeout=None):
    """Run a snapshot to completion.  Returns (returncode, seconds, log_path)."""
    log_path = os.path.join(workdir, log_name)
    cmd = [tool("xsim"), snapshot, "--nolog", "-R"]
    for a in plusargs:
        cmd += ["-testplusarg", a]
    rc, sec = run_cmd(cmd, workdir, log_path, timeout=timeout)
    return rc, sec, log_path


def read_text(path):
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        return f.read()


def _md_cell(value):
    """Escape pipes so md2docx does not split a cell. Backslash is consumed by split_row."""
    return str(value).replace("\\", "\\\\").replace("|", "\\|")


def md_table(header, rows):
    out = ["| " + " | ".join(_md_cell(h) for h in header) + " |",
           "|" + "|".join("---" for _ in header) + "|"]
    for r in rows:
        out.append("| " + " | ".join(_md_cell(c) for c in r) + " |")
    return "\n".join(out) + "\n"

def setup_mpl():
    """matplotlib with a CJK-capable font (Windows: Microsoft YaHei / SimHei)."""
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    plt.rcParams["font.sans-serif"] = ["Microsoft YaHei", "SimHei", "Noto Sans CJK SC", "DejaVu Sans"]
    plt.rcParams["axes.unicode_minus"] = False
    plt.rcParams["figure.dpi"] = 110
    plt.rcParams["savefig.dpi"] = 160
    plt.rcParams["axes.grid"] = True
    plt.rcParams["grid.alpha"] = 0.3
    return plt


def read_csv(path):
    import csv
    if not os.path.exists(path):
        return []
    with open(path, "r", encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))
