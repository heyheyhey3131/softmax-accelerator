#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plot_arch.py —— 画微架构框图与 FSM/时间线图（matplotlib，供报告使用）。
  report/figs/fig_arch.png      基线 + v2 升级数据通路框图
  report/figs/fig_fsm.png       FSM 状态链 + 基线/v2 各状态周期占用（取自 results/cycles.csv 实测）
"""
import os

from matplotlib.patches import FancyArrowPatch, FancyBboxPatch

from common import FIG_DIR, RES_DIR, read_csv, setup_mpl

plt = setup_mpl()


def box(ax, x, y, w, h, text, fc="#e8f0fb", ec="#2f5597", fs=8.3, lw=1.2):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.08", fc=fc, ec=ec, lw=lw))
    ax.text(x + w / 2, y + h / 2, text, ha="center", va="center", fontsize=fs)


def arrow(ax, p0, p1, text=None, color="#333333", style="-|>", ls="-", fs=7.5, off=(0, 0.12), rad=0.0):
    ax.add_patch(FancyArrowPatch(p0, p1, arrowstyle=style, mutation_scale=11, color=color, lw=1.1, ls=ls,
                                 connectionstyle="arc3,rad=%g" % rad))
    if text:
        ax.text((p0[0] + p1[0]) / 2 + off[0], (p0[1] + p1[1]) / 2 + off[1], text, ha="center", va="center",
                fontsize=fs, color=color)


def fig_arch():
    fig, ax = plt.subplots(figsize=(16.0, 7.2))
    ax.set_xlim(0, 19.4)
    ax.set_ylim(0, 9.0)
    ax.axis("off")
    ax.grid(False)
    D, P, C, M, V2 = "#e8f0fb", "#fde9d9", "#e2f0d9", "#fff2cc", "#d9f2f7"
    box(ax, 1.2, 7.55, 17.0, 0.9, "cfg 锁存 (N / mode / h / iters) + 主 FSM：IDLE → LOAD → MAX → [EXP] → SUM → RECIP → OUT",
        fc=C, ec="#548235", fs=9)
    box(ax, 1.2, 5.85, 2.0, 1.15, "max（流式）\n+ v2 自然底 Online\n256×26 ROM 复用\ne^(q/8)=2^k·M", fc=V2, ec="#0e7490", fs=7.8)
    box(ax, 1.2, 3.65, 2.0, 1.35, "in_buf\n256×8/9 分布式 RAM\n可选 EN_MASK(tuser)", fc=M, ec="#bf9000")
    box(ax, 3.85, 3.65, 1.75, 1.35, "sub_clamp\nd = max − x\n域判定 / 置 0", fc=D)
    box(ax, 6.2, 5.65, 2.85, 1.2, "v2 exp_lut（推荐, 0 DSP）\n95 项直查 ROM，2 级流水\n与 h=0.125 逐点一致", fc=V2, ec="#0e7490", fs=8.0)
    box(ax, 6.2, 3.85, 2.85, 1.2, "exp_pla（基线）\nROM(w,b) 16..128 段\n1×DSP48E1，6 级流水", fc=P, ec="#c55a11", fs=8.0)
    box(ax, 6.2, 2.05, 2.85, 1.2, "exp_iexp（无 ROM）\n常数除 177 + 平方 + 移位\n无 ROM / 无 DSP，9 级", fc=P, ec="#c55a11", fs=8.0)
    box(ax, 9.65, 3.9, 0.95, 1.0, "mode\n选择", fc="#f2f2f2", ec="#7f7f7f", fs=8)
    box(ax, 11.2, 5.65, 1.8, 1.0, "acc / s20>>4\n25 bit 累加和", fc=D)
    box(ax, 13.5, 5.65, 2.5, 1.0, "recip（64×16b 种子表）\n原 LOD(4 步) / v2 无减法\n种子表(1~2 步, 省 20~30 拍)", fc=V2, ec="#0e7490", fs=7.5)
    box(ax, 11.2, 3.6, 2.95, 1.3, "mul25 共享乘法器\np = (rm+1)·b + rnd·2³¹\n2×DSP48E1，4 级流水", fc=P, ec="#c55a11")
    box(ax, 14.75, 3.6, 1.45, 1.3, "requant\n取 p[39:32]\n饱和 255", fc=D)
    box(ax, 16.75, 3.6, 1.5, 1.3, "out_fifo\n32×9 LUTRAM\n寄存输出", fc=M, ec="#bf9000")

    arrow(ax, (0.1, 4.3), (1.2, 4.3), "s_axis\ntdata[7:0]", off=(0, 0.42))
    arrow(ax, (0.65, 4.3), (0.65, 6.4), None)
    arrow(ax, (0.65, 6.4), (1.2, 6.4), None)
    arrow(ax, (3.2, 4.3), (3.85, 4.3), "x")
    arrow(ax, (3.2, 6.1), (4.7, 6.1), None)
    arrow(ax, (4.7, 6.1), (4.7, 5.0), "max", off=(0.28, 0.1))
    arrow(ax, (4.7, 6.1), (6.2, 6.25), "x, max", off=(-0.1, 0.2), color="#0e7490")
    arrow(ax, (5.6, 4.4), (6.2, 4.45), "u")
    arrow(ax, (5.6, 3.9), (6.2, 2.75), "n")
    arrow(ax, (9.05, 6.2), (9.65, 4.65), None)
    arrow(ax, (9.05, 4.45), (9.65, 4.4), None)
    arrow(ax, (9.05, 2.65), (9.65, 4.1), None)
    arrow(ax, (10.6, 4.6), (11.2, 5.95), "e_q (EXP)", off=(-0.55, 0.4))
    arrow(ax, (10.6, 4.25), (11.2, 4.25), "e_q\n(OUT)", off=(0.0, -0.42))
    arrow(ax, (2.2, 7.0), (12.1, 6.65), "online s20>>4（跳过 EXP 遍）", off=(0, 0.56), color="#0e7490", ls="--", rad=-0.08)
    arrow(ax, (13.0, 6.15), (13.5, 6.15), "acc")
    arrow(ax, (14.4, 5.65), (13.5, 4.9), "rm, δ / s_q", off=(1.0, 0.05))
    arrow(ax, (12.5, 4.9), (14.0, 5.65), "p", off=(-0.3, 0.05), color="#7f7f7f")
    arrow(ax, (14.15, 4.25), (14.75, 4.25), "p")
    arrow(ax, (16.2, 4.25), (16.75, 4.25), None)
    arrow(ax, (18.25, 4.25), (19.0, 4.25), None)
    ax.text(18.85, 4.7, "m_axis\ntdata[7:0]", ha="center", va="center", fontsize=7.5)
    arrow(ax, (17.5, 3.6), (17.5, 1.25), None, color="#548235", ls="--", style="-")
    arrow(ax, (17.5, 1.25), (2.2, 1.25), "credit：已发射未送出元素数 < 32 才从 in_buf 发射下一元素（OUT 遍无停顿反压）",
          color="#548235", ls="--", style="-", off=(0, 0.2), fs=8)
    arrow(ax, (2.2, 1.25), (2.2, 3.65), None, color="#548235", ls="--")
    ax.text(9.4, 0.45, "青：v2 架构升级模块（95 项直查 LUT / 64×16b 无减法种子表 / 自然底 Online / 可选 EN_MASK）  橙：含 DSP/算术流水  黄：分布式 RAM  绿：控制。"
            "  v2 两遍版 2×DSP / 0 BRAM；自然底单遍版 2×DSP / 0.5 BRAM。",
            ha="center", fontsize=8.5, color="#404040")
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_arch.png"))
    plt.close(fig)


def fig_fsm():
    cyc = read_csv(os.path.join(RES_DIR, "cycles.csv"))
    fig, axs = plt.subplots(2, 1, figsize=(13.8, 6.8), gridspec_kw=dict(height_ratios=[0.95, 1.35]))
    ax = axs[0]
    ax.set_xlim(0, 14)
    ax.set_ylim(0.6, 3.95)
    ax.axis("off")
    ax.grid(False)
    states = [("IDLE", "等 start\n锁存 cfg"), ("LOAD", "收 N 拍写 in_buf\n流式 max/online"), ("MAX", "max/s20 就绪\n(online 跳 EXP)"),
              ("EXP", "第 2 遍：exp→acc\n1 元素/拍"), ("SUM", "acc 就绪\n启动 recip (1 拍)"),
              ("RECIP", "LOD/种子表 +\niters×2 次乘法"), ("OUT", "输出遍：exp→×r\n→饱和→FIFO")]
    conds = ["start", "tlast 或\n计数=N", "", "末元素\n已累加", "", "NR 完成", "末拍送出"]
    for i, (nm, desc) in enumerate(states):
        x = 0.3 + i * 1.95
        box(ax, x, 1.55, 1.45, 0.8, nm, fc="#e2f0d9", ec="#548235", fs=11)
        ax.text(x + 0.72, 1.05, desc, ha="center", va="center", fontsize=7.8)
        if i < 6:
            arrow(ax, (x + 1.45, 1.95), (x + 1.95, 1.95), conds[i], off=(0, 0.42), fs=7.5)
    arrow(ax, (0.3 + 2 * 1.95 + 0.72, 2.35), (0.3 + 4 * 1.95 + 0.72, 2.35), "online 模式跳过 EXP 遍",
          color="#0e7490", ls="--", rad=-0.22, off=(0, 0.65), fs=8)
    arrow(ax, (0.3 + 6 * 1.95 + 0.72, 2.35), (0.3 + 0.72, 2.35), conds[6] + "（done=1）", rad=0.12, off=(0, 0.98), fs=8)
    ax.text(7.0, 3.85, "主 FSM 状态链（两遍 7 状态 / online 单遍跳过 EXP）", ha="center", va="center", fontsize=11)

    ax = axs[1]
    keys = ["s_load", "s_max", "s_exp", "s_sum", "s_recip", "s_out"]
    names = ["LOAD", "MAX", "EXP", "SUM", "RECIP", "OUT"]
    cols = ["#9dc3e6", "#ffd966", "#f4b183", "#c9c9c9", "#a9d18e", "#b4a7d6"]
    by_k = {(int(r["mode"]), int(r["iters"]), int(r["len"])): r for r in cyc if r.get("s_load") not in (None, "", "0")}
    specs = [
        ((0, 4, 8),   "基线 PLA N=8 (4NR)"),
        ((2, 2, 8),   "v2 直查 LUT N=8 (2NR)"),
        ((2, 1, 8),   "v2 直查 LUT N=8 (1NR)"),
        ((4, 1, 8),   "v2 自然底 Online N=8 (1NR)"),
        ((0, 4, 128), "基线 PLA N=128 (4NR)"),
        ((2, 2, 128), "v2 直查 LUT N=128 (2NR)"),
        ((4, 2, 128), "v2 自然底 Online N=128 (2NR)"),
        ((4, 1, 128), "v2 自然底 Online N=128 (1NR)"),
    ]
    rows = [(lab, by_k[k]) for k, lab in specs if k in by_k]
    if rows:
        for yi, (lab, r) in enumerate(rows):
            left = 0.0
            tot = float(r["cyc_min"])
            for k, nm, c in zip(keys, names, cols):
                v = float(r[k])
                if v <= 0:
                    continue
                ax.barh(yi, v / tot * 100, left=left, color=c, edgecolor="white", label=nm if yi == 0 else None)
                if v / tot > 0.045:
                    ax.text(left + v / tot * 50, yi, "%s\n%d" % (nm, v), ha="center", va="center", fontsize=7.5)
                left += v / tot * 100
        ax.set_yticks(range(len(rows)))
        ax.set_yticklabels(["%s\n(%s 拍)" % (lab, r["cyc_min"]) for lab, r in rows], fontsize=8.5)
        ax.set_xlabel("各状态占单帧周期的比例 (%) —— RTL 仿真实测（无反压）")
        ax.set_xlim(0, 100)
        ax.legend(ncol=6, fontsize=8, loc="upper center", bbox_to_anchor=(0.5, 1.15))
        ax.grid(False)
    fig.tight_layout()
    fig.savefig(os.path.join(FIG_DIR, "fig_fsm.png"))
    plt.close(fig)


if __name__ == "__main__":
    os.makedirs(FIG_DIR, exist_ok=True)
    fig_arch()
    fig_fsm()
    print("[plot_arch] -> report/figs/fig_arch.png, fig_fsm.png")
