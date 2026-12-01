#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plot_arch.py —— 画微架构框图与 FSM/时间线图（matplotlib，供报告使用）。
  report/figs/fig_arch.png      数据通路框图
  report/figs/fig_fsm.png       FSM 状态链 + 各状态周期占用（取自 results/cycles.csv 的 RTL 实测）
"""
import os

from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

from common import FIG_DIR, RES_DIR, read_csv, setup_mpl

plt = setup_mpl()


def box(ax, x, y, w, h, text, fc="#e8f0fb", ec="#2f5597", fs=8.5, lw=1.2):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.08", fc=fc, ec=ec, lw=lw))
    ax.text(x + w / 2, y + h / 2, text, ha="center", va="center", fontsize=fs)


def arrow(ax, p0, p1, text=None, color="#333333", style="-|>", ls="-", fs=7.5, off=(0, 0.12), rad=0.0):
    ax.add_patch(FancyArrowPatch(p0, p1, arrowstyle=style, mutation_scale=11, color=color, lw=1.1, ls=ls,
                                 connectionstyle="arc3,rad=%g" % rad))
    if text:
        ax.text((p0[0] + p1[0]) / 2 + off[0], (p0[1] + p1[1]) / 2 + off[1], text, ha="center", va="center",
                fontsize=fs, color=color)


def fig_arch():
    fig, ax = plt.subplots(figsize=(15.5, 6.6))
    ax.set_xlim(0, 18.6)
    ax.set_ylim(0, 8.0)
    ax.axis("off")
    ax.grid(False)
    D, P, C, M = "#e8f0fb", "#fde9d9", "#e2f0d9", "#fff2cc"
    box(ax, 1.3, 6.75, 16.8, 0.95, "cfg 锁存 (N / mode / h / iters) + 主 FSM：IDLE → LOAD → MAX → EXP → SUM → RECIP → OUT",
        fc=C, ec="#548235", fs=9)
    box(ax, 1.3, 5.15, 1.9, 0.95, "max（流式）\n1 个有符号比较器", fc=D)
    box(ax, 1.3, 3.25, 1.9, 1.25, "in_buf\n256×8 分布式 RAM\n写: LOAD  读: EXP/OUT", fc=M, ec="#bf9000")
    box(ax, 3.9, 3.25, 1.8, 1.25, "sub_clamp\nd = max − x\n域判定 / 置 0", fc=D)
    box(ax, 6.4, 4.45, 2.7, 1.25, "exp_pla\nROM(w,b) 16/32/64/128 段\nMAC: 1×DSP48E1，6 级流水", fc=P, ec="#c55a11")
    box(ax, 6.4, 2.05, 2.7, 1.25, "exp_iexp（I-BERT）\n常数除 177 + 平方 + 移位\n无 ROM / 无 DSP，9 级流水", fc=P, ec="#c55a11")
    box(ax, 9.75, 3.45, 0.9, 0.85, "mode\n选择", fc="#f2f2f2", ec="#7f7f7f", fs=8)
    box(ax, 11.2, 5.0, 1.7, 0.95, "acc\n25 bit 累加器", fc=D)
    box(ax, 13.4, 5.0, 2.2, 0.95, "recip\nLOD 种子 + NR 时序机", fc=D)
    box(ax, 11.2, 3.2, 2.9, 1.25, "mul25 共享乘法器\np = (rm+1)·b + rnd·2³¹\n2×DSP48E1，4 级流水", fc=P, ec="#c55a11")
    box(ax, 14.7, 3.2, 1.4, 1.25, "requant\n取 p[39:32]\n饱和 255", fc=D)
    box(ax, 16.6, 3.2, 1.5, 1.25, "out_fifo\n32×9 LUTRAM\n寄存输出", fc=M, ec="#bf9000")

    arrow(ax, (0.1, 3.9), (1.3, 3.9), "s_axis\ntdata[7:0]", off=(0, 0.42))
    arrow(ax, (0.7, 3.9), (0.7, 5.6), None)
    arrow(ax, (0.7, 5.6), (1.3, 5.6), None)
    arrow(ax, (3.2, 3.9), (3.9, 3.9), "x")
    arrow(ax, (3.2, 5.6), (4.8, 5.6), None)
    arrow(ax, (4.8, 5.6), (4.8, 4.5), "max", off=(0.3, 0.1))
    arrow(ax, (5.7, 4.1), (6.4, 4.9), "u", off=(-0.15, 0.12))
    arrow(ax, (5.7, 3.6), (6.4, 2.8), "n", off=(-0.15, -0.12))
    arrow(ax, (9.1, 5.0), (9.75, 4.1), None)
    arrow(ax, (9.1, 2.7), (9.75, 3.6), None)
    arrow(ax, (10.65, 4.1), (11.2, 5.3), "e_q (EXP 遍)", off=(-0.75, 0.42))
    arrow(ax, (10.65, 3.8), (11.2, 3.8), "e_q\n(OUT 遍)", off=(0.0, -0.45))
    arrow(ax, (12.9, 5.5), (13.4, 5.5), "acc")
    arrow(ax, (14.2, 5.0), (13.4, 4.45), "rm, δ / s_q", off=(0.95, 0.02))
    arrow(ax, (12.4, 4.45), (13.9, 5.0), "p", off=(-0.35, 0.05), color="#7f7f7f")
    arrow(ax, (14.1, 3.8), (14.7, 3.8), "p")
    arrow(ax, (16.1, 3.8), (16.6, 3.8), None)
    arrow(ax, (18.1, 3.8), (18.55, 3.8), None)
    ax.text(18.3, 4.25, "m_axis\ntdata[7:0]", ha="center", va="center", fontsize=7.5)
    # credit feedback
    arrow(ax, (17.35, 3.2), (17.35, 1.2), None, color="#548235", ls="--", style="-")
    arrow(ax, (17.35, 1.2), (2.25, 1.2), "credit：已发射未送出的元素数 < 32 才从 in_buf 读下一元素（OUT 遍免停顿反压）",
          color="#548235", ls="--", style="-", off=(0, 0.2), fs=8)
    arrow(ax, (2.25, 1.2), (2.25, 3.25), None, color="#548235", ls="--")
    # control fan-out
    for x, y in ((2.25, 6.1), (5.3, 4.5), (7.75, 5.7), (12.05, 5.95), (14.5, 5.95), (15.4, 4.45), (17.35, 4.45)):
        arrow(ax, (x, 6.75), (x, y), None, color="#548235", ls=":")
    ax.text(9.3, 0.45, "蓝：组合/寄存数据通路   橙：含乘法器的流水单元   黄：存储   绿：控制。"
            "  第 2 遍（EXP）与第 3 遍（OUT）复用同一条 in_buf→sub_clamp→exp 流水线，吞吐 1 元素/周期。",
            ha="center", fontsize=8.5, color="#404040")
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
    states = [("IDLE", "等 start\n锁存 cfg"), ("LOAD", "收 N 拍写 in_buf\n流式求 max"), ("MAX", "max 就绪\n清 acc (1 拍)"),
              ("EXP", "第 2 遍：sub→exp\n→acc，1 元素/拍"), ("SUM", "acc 就绪\n启动 recip (1 拍)"),
              ("RECIP", "LOD 种子 +\niters×2 次乘法"), ("OUT", "第 3 遍：sub→exp\n→×r→饱和→FIFO")]
    conds = ["start", "tlast 或\n计数=N", "", "末元素\n已累加", "", "NR 完成", "末拍送出"]
    for i, (nm, desc) in enumerate(states):
        x = 0.3 + i * 1.95
        box(ax, x, 1.55, 1.45, 0.8, nm, fc="#e2f0d9", ec="#548235", fs=11)
        ax.text(x + 0.72, 1.05, desc, ha="center", va="center", fontsize=8)
        if i < 6:
            arrow(ax, (x + 1.45, 1.95), (x + 1.95, 1.95), conds[i], off=(0, 0.42), fs=7.5)
    arrow(ax, (0.3 + 6 * 1.95 + 0.72, 2.35), (0.3 + 0.72, 2.35), conds[6] + "（done=1）", rad=0.1, off=(0, 0.78), fs=8)
    ax.text(7.0, 3.75, "主 FSM（与资料包 §5.2 一致的 7 个状态）", ha="center", va="center", fontsize=11)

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
                    ax.text(left + v / tot * 50, yi, "%s\n%d" % (nm, v), ha="center", va="center", fontsize=8)
                left += v / tot * 100
        ax.set_yticks(range(len(rows)))
        ax.set_yticklabels(["N=%s\n(%s 拍)" % (r["len"], r["cyc_min"]) for r in rows])
        ax.set_xlabel("各状态占一帧周期的比例 (%)   —— RTL 仿真实测，PLA，iters=4，无反压")
        ax.set_xlim(0, 100)
        ax.legend(ncol=6, fontsize=8, loc="upper center", bbox_to_anchor=(0.5, 1.16))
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
