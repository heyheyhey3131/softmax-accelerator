#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plot_arch.py —— 画微架构框图与 FSM/时间线图（matplotlib，供报告使用）。
  report/figs/fig_arch.png      数据通路框图
  report/figs/fig_fsm.png       FSM 状态链 + 各状态周期占用（取自 results/cycles.csv 的 RTL 实测）
"""
import os

from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

from common import FIG_DIR, RES_DIR, read_csv, setup_mpl, fs as tfs

plt = setup_mpl()


def box(ax, x, y, w, h, text, fc="#e8f0fb", ec="#2f5597", fs=tfs(8.5), lw=1.2):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.08", fc=fc, ec=ec, lw=lw))
    ax.text(x + w / 2, y + h / 2, text, ha="center", va="center", fontsize=fs)


def arrow(ax, p0, p1, text=None, color="#333333", style="-|>", ls="-", fs=tfs(7.5), off=(0, 0.12), rad=0.0):
    ax.add_patch(FancyArrowPatch(p0, p1, arrowstyle=style, mutation_scale=11, color=color, lw=1.1, ls=ls,
                                 connectionstyle="arc3,rad=%g" % rad))
    if text:
        ax.text((p0[0] + p1[0]) / 2 + off[0], (p0[1] + p1[1]) / 2 + off[1], text, ha="center", va="center",
                fontsize=fs, color=color)


def fig_arch():
    fig, ax = plt.subplots(figsize=(15.5, 6.2))
    ax.set_xlim(-0.5, 20.5)
    ax.set_ylim(0, 8)
    ax.axis("off")
    ax.grid(False)
    D, P, C, M = "#e8f0fb", "#fde9d9", "#e2f0d9", "#fff2cc"
    box(ax, 0.6, 7.0, 18.8, 0.9, "主 FSM：IDLE→LOAD→MAX→EXP→SUM→RECIP→OUT", fc=C, ec="#548235", fs=tfs(9))
    box(ax, 0.6, 4.2, 2.2, 1.3, "in_buf", fc=M, ec="#bf9000")
    box(ax, 3.3, 4.2, 2.0, 1.3, "sub", fc=D)
    box(ax, 5.8, 5.1, 2.8, 1.2, "exp_pla", fc=P, ec="#c55a11")
    box(ax, 5.8, 3.1, 2.8, 1.2, "exp_iexp", fc=P, ec="#c55a11")
    box(ax, 9.2, 4.2, 1.2, 1.3, "mode", fc="#f2f2f2", ec="#7f7f7f", fs=tfs(8))
    box(ax, 11.0, 4.2, 2.0, 1.3, "acc", fc=D)
    box(ax, 13.6, 4.2, 2.2, 1.3, "recip", fc=D)
    box(ax, 11.0, 1.3, 2.6, 1.3, "mul25", fc=P, ec="#c55a11")
    box(ax, 14.2, 1.3, 2.2, 1.3, "requant", fc=D)
    box(ax, 17.0, 1.3, 2.4, 1.3, "out_fifo", fc=M, ec="#bf9000")

    arrow(ax, (0.0, 4.85), (0.6, 4.85), "s_axis", off=(0, 0.55))
    arrow(ax, (2.8, 4.85), (3.3, 4.85), "x", off=(0, 0.45))
    arrow(ax, (5.3, 5.05), (5.8, 5.6), "max", off=(-0.2, 0.35))
    arrow(ax, (5.3, 4.55), (5.8, 3.9), None)
    arrow(ax, (8.6, 5.6), (9.2, 5.0), None)
    arrow(ax, (8.6, 3.8), (9.2, 4.4), None)
    arrow(ax, (10.4, 4.85), (11.0, 4.85), "e_q", off=(0, 0.45))
    arrow(ax, (13.0, 4.85), (13.6, 4.85), "acc", off=(0, 0.45))
    arrow(ax, (10.4, 4.3), (11.0, 2.4), "e_q", off=(-0.55, 0.1))
    arrow(ax, (14.7, 4.2), (13.2, 2.6), "rm", off=(0.7, 0.1))
    arrow(ax, (13.6, 1.95), (14.2, 1.95), "p", off=(0, 0.45))
    arrow(ax, (16.4, 1.95), (17.0, 1.95), None)
    arrow(ax, (19.4, 1.95), (19.9, 1.95), None)
    ax.text(19.4, 2.65, "m_axis", ha="center", va="center", fontsize=tfs(8))
    ax.text(10.0, 0.45, "蓝：数据通路   橙：乘法流水   黄：存储   绿：控制",
            ha="center", fontsize=tfs(8), color="#404040")
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_arch.png"))
    plt.close(fig)


def fig_fsm():
    cyc = read_csv(os.path.join(RES_DIR, "cycles.csv"))
    fig, axs = plt.subplots(2, 1, figsize=(13.5, 6.4), gridspec_kw=dict(height_ratios=[1.0, 1.25]))
    ax = axs[0]
    ax.set_xlim(0, 14)
    ax.set_ylim(0.6, 3.9)
    ax.axis("off")
    ax.grid(False)
    states = [("IDLE", "等 start\n锁存 cfg"), ("LOAD", "收 N 拍\n求 max"), ("MAX", "清 acc"),
              ("EXP", "sub→exp\n→acc"), ("SUM", "启动 recip"),
              ("RECIP", "LOD + NR"), ("OUT", "×r→饱和\n→FIFO")]
    conds = ["start", "tlast", "", "末元素", "", "NR 完成", "done=1"]
    for i, (nm, desc) in enumerate(states):
        x = 0.3 + i * 1.95
        box(ax, x, 1.55, 1.45, 0.8, nm, fc="#e2f0d9", ec="#548235", fs=tfs(11))
        ax.text(x + 0.72, 1.05, desc, ha="center", va="center", fontsize=tfs(8))
        if i < 6:
            arrow(ax, (x + 1.45, 1.95), (x + 1.95, 1.95), conds[i], off=(0, 0.42), fs=tfs(7.5))
    arrow(ax, (0.3 + 6 * 1.95 + 0.72, 2.35), (0.3 + 0.72, 2.35), conds[6], rad=0.1, off=(0, 0.78), fs=tfs(8))
    ax.text(7.0, 3.75, "主 FSM（与资料包 §5.2 一致的 7 个状态）", ha="center", va="center", fontsize=tfs(11))

    ax = axs[1]
    keys = ["s_load", "s_max", "s_exp", "s_sum", "s_recip", "s_out"]
    names = ["LOAD", "MAX", "EXP", "SUM", "RECIP", "OUT"]
    cols = ["#9dc3e6", "#ffd966", "#f4b183", "#c9c9c9", "#a9d18e", "#b4a7d6"]
    rows = [r for r in cyc if r["mode"] == "0" and r["iters"] == "4" and r["len"] in ("8", "64", "128", "256")
            and r.get("s_load") not in (None, "", "0")]
    if rows:
        rows.sort(key=lambda r: int(r["len"]))
        for yi, r in enumerate(rows):
            left = 0.0
            tot = float(r["cyc_min"])
            for k, nm, c in zip(keys, names, cols):
                v = float(r[k])
                ax.barh(yi, v / tot * 100, left=left, color=c, edgecolor="white", label=nm if yi == 0 else None)
                if v / tot > 0.035:
                    ax.text(left + v / tot * 50, yi, "%s\n%d" % (nm, v), ha="center", va="center", fontsize=tfs(8))
                left += v / tot * 100
        ax.set_yticks(range(len(rows)))
        ax.set_yticklabels(["N=%s\n(%s 拍)" % (r["len"], r["cyc_min"]) for r in rows])
        ax.set_xlabel("各状态占一帧周期的比例 (%)   —— RTL 仿真实测，PLA，iters=4，无反压")
        ax.set_xlim(0, 100)
        ax.legend(ncol=6, fontsize=tfs(8), loc="upper center", bbox_to_anchor=(0.5, 1.16))
        ax.grid(False)
    else:
        ax.text(0.5, 0.5, "先运行 run_regression.py 生成 results/cycles.csv", ha="center", transform=ax.transAxes)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_fsm.png"))
    plt.close(fig)


if __name__ == "__main__":
    os.makedirs(FIG_DIR, exist_ok=True)
    fig_arch()
    fig_fsm()
    print("[plot_arch] -> report/figs/fig_arch.png, fig_fsm.png")
