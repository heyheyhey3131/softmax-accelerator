#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plot_wave.py —— 跑一小段 RTL 仿真并导出 VCD，画接口时序图（报告用）。
  帧 1：N=8，PLA h=0.5，iters=4，无反压
  帧 2：N=8，i-exp，iters=3，m_axis_tready 随机反压
输出：report/figs/fig_wave.png（两帧的 FSM 状态、AXI4-Stream 握手与数据）
"""
import os
import re

import numpy as np

from common import FIG_DIR, RTL_DIR, RTL_FILES, SIM_DIR, TB_DIR, read_text, setup_mpl, fs as tfs, xsim_build, xsim_run
import gen_vectors as gv
import softmax_ref as ref

STATE = {0: "IDLE", 1: "LOAD", 2: "MAX", 3: "EXP", 4: "SUM", 5: "RECIP", 6: "OUT"}


def parse_vcd(path, wanted):
    """Minimal VCD reader -> {name: [(time, value_string), ...]} for the wanted hierarchical names."""
    ids, scope, data = {}, [], {}
    t = 0
    with open(path, "r", encoding="ascii", errors="replace") as f:
        for line in f:
            s = line.strip()
            if not s:
                continue
            if s.startswith("$scope"):
                scope.append(s.split()[2])
            elif s.startswith("$upscope"):
                scope.pop()
            elif s.startswith("$var"):
                p = s.split()
                name = ".".join(scope + [p[4]])
                if name in wanted:
                    ids.setdefault(p[3], []).append(name)
                    data[name] = []
            elif s[0] == "#":
                t = int(s[1:])
            elif s[0] in "01xXzZ" and len(s) >= 2 and s[1:] in ids:
                for nm in ids[s[1:]]:
                    data[nm].append((t, s[0]))
            elif s[0] in "bB":
                v, i = s[1:].split()
                if i in ids:
                    for nm in ids[i]:
                        data[nm].append((t, v))
    return data


def value_at(tr, times):
    """Sample a transition list at the given times (value just before each time)."""
    out, j, cur = [], 0, "x"
    for tt in times:
        while j < len(tr) and tr[j][0] < tt:
            cur = tr[j][1]
            j += 1
        out.append(cur)
    return out


def to_int(v):
    return int(v, 2) if re.fullmatch(r"[01]+", v) else None


def main():
    plt = setup_mpl()
    wd = os.path.join(SIM_DIR, "wave")
    os.makedirs(wd, exist_ok=True)
    rng = np.random.default_rng(7)
    w = gv.StimWriter(os.path.join(wd, "stim.txt"), 0)
    v1 = np.array([24, -40, 8, 0, 16, -128, 20, 12], dtype=np.int64)
    v2 = ref.random_vector(rng, 8, "attn")
    w.add("wave", v1, 0, 1, 4, 0)
    w.add("wave", v2, 1, 1, 3, 2)
    w.close()
    exp1 = ref.softmax_trace(v1, 0, 1, 4)["out"]
    srcs = [os.path.join(RTL_DIR, f) for f in RTL_FILES] + [os.path.join(TB_DIR, "tb_softmax_top.v")]
    if not xsim_build(wd, "tb_softmax_top", srcs, "snap_top"):
        raise SystemExit("build failed, see sim/wave/*.log")
    rc, sec, lp = xsim_run(wd, "snap_top", ["STIM=stim.txt", "OUT=rtl_out.txt", "VCD=1"], "sim.log")
    if "RESULT: PASS" not in read_text(lp):
        raise SystemExit("simulation failed, see " + lp)

    top = "tb_softmax_top"
    sig = {n: top + "." + n for n in ("clk", "start", "busy", "done", "s_tvalid", "s_tready", "s_tdata", "s_tlast",
                                      "m_tvalid", "m_tready", "m_tdata", "m_tlast")}
    sig["state"] = top + ".dut.state"
    data = parse_vcd(os.path.join(wd, "wave.vcd"), set(sig.values()))
    clk = data[sig["clk"]]
    edges = [t for t, v in clk if v == "1"]                    # rising edges (ps)
    smp = {k: value_at(data[v], edges) for k, v in sig.items() if k != "clk"}
    st = [to_int(v) for v in smp["state"]]
    # frame boundaries: first cycle with state != IDLE ... back to IDLE
    frames, i = [], 0
    while i < len(st):
        if st[i] not in (0, None):
            j = i
            while j < len(st) and st[j] != 0:
                j += 1
            frames.append((max(0, i - 2), min(len(st), j + 3)))
            i = j
        else:
            i += 1
    fig, axs = plt.subplots(len(frames), 1, figsize=(15.5, 4.4 * len(frames)))
    if len(frames) == 1:
        axs = [axs]
    rows = ["start", "busy", "state", "s_tvalid", "s_tready", "s_tdata", "s_tlast", "m_tvalid", "m_tready",
            "m_tdata", "m_tlast", "done"]
    titles = ["帧 1：N=8，PLA h=0.5，iters=4，下游始终 ready（期望输出 %s）" % " ".join(str(int(v)) for v in exp1),
              "帧 2：N=8，i-exp，iters=3，m_axis_tready 随机反压"]
    for ax, (a, b), title in zip(axs, frames, titles):
        n = b - a
        for r, name in enumerate(rows):
            y0 = (len(rows) - 1 - r) * 1.3
            vals = smp[name][a:b]
            if name in ("state", "s_tdata", "m_tdata"):
                k = 0
                while k < n:
                    m = k
                    while m + 1 < n and vals[m + 1] == vals[k]:
                        m += 1
                    iv = to_int(vals[k])
                    show = True
                    if name == "state":
                        txt = STATE.get(iv, "?")
                    else:
                        txt = "" if iv is None else str(iv if name == "m_tdata" else (iv - 256 if iv > 127 else iv))
                        gate = smp["s_tvalid" if name == "s_tdata" else "m_tvalid"][a + k]
                        show = (gate == "1")
                    ax.fill_between([k, m + 1], y0, y0 + 0.9, color="#dbe5f1" if show else "#f2f2f2", lw=0)
                    ax.plot([k, k], [y0, y0 + 0.9], color="#7f7f7f", lw=0.5)
                    if show and (m + 1 - k) * 15.5 / n > 0.24 * max(1, len(txt)) * 0.55:
                        ax.text((k + m + 1) / 2, y0 + 0.45, txt, ha="center", va="center", fontsize=tfs(6.5))
                    k = m + 1
            else:
                ys = [y0 + (0.9 if v == "1" else 0.0) for v in vals]
                ax.step(range(n + 1), ys + [ys[-1]], where="post", color="#1f4e79", lw=1.0)
            ax.text(-0.8, y0 + 0.45, name, ha="right", va="center", fontsize=tfs(8))
        ax.set_xlim(-0.5, n)
        ax.set_ylim(-0.3, len(rows) * 1.3)
        ax.set_yticks([])
        ax.set_xlabel("时钟周期（从该帧起点前 2 拍计）")
        ax.set_title(title, fontsize=tfs(10))
        ax.grid(False)
        for sp in ("top", "right", "left"):
            ax.spines[sp].set_visible(False)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_wave.png"))
    plt.close(fig)
    print("[plot_wave] -> report/figs/fig_wave.png (%d frames)" % len(frames))


if __name__ == "__main__":
    main()
