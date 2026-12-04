# 综合/实现汇总（自动生成：scripts/run_synth.py）

器件 xc7z020clg400-1，Vivado 2019.2，out-of-context 综合 + 布局布线。非时钟输入的建立时间与全部输出的外部延迟预算 = 时钟周期的 20%（**随周期联动**：5 ns→1.0 ns，3 ns→0.6 ns）。输入 delay 用显式端口列表施加（本机 Vivado 不能使用 remove_from_collection）。输入 hold 设 false_path，**仅为 OOC 阶段豁免**（虚拟时钟 0 源延迟对片内约 1.7 ns 插入延迟的虚假 hold），不等价于板级/系统集成后的输入 hold 签核；集成到共享时钟树后须重新签核 I/O hold/setup。功耗为 report_power 向量无关估算。

“输入delay缺失”为 0 才表示该次构建的接口时序已闭合；n/a 是修复前的旧产物。**片内 WNS** 是布线后 reg-to-reg 路径组的独立 WNS（`timing_paths_reg2reg.rpt`），与输入/输出边界路径分列；“非输出违例端点”= 总违例端点 − 输出端口违例端点，即片内 reg-to-reg 或输入到寄存器的违例数。

**Fmax 口径（P0-2）**：外部延迟预算随周期变化，故 `1/(T−WNS)` 的折算混合了不同 io_delay 预算，**不能当作保证频率**，尤其不能用 3.5/3.0 ns 的违例值反推高频。下表“通过频点”= 1000/约束周期（仅时序满足时给出），是实测通过的约束频点；违例变体不给通过频点，改列其真实片内 WNS。当前 OOC 约束下已通过的最高实测频点为 **200 MHz**（full，5.0 ns，WNS=+0.682 ns）。

| 变体 | 约束(ns) | 通过频点(MHz) | WNS(ns) | 片内WNS(ns) | WHS(ns) | 违例端点(总) | 非输出违例 | 输入delay缺失 | LUT | 其中LUTRAM | FF | DSP | BRAM | 总功耗(W) | 动态(W) | 静态(W) | 时序 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| full | 5.0 | 200.0 | 0.682 | +0.816 | 0.076 | 0 | 0 | 0 | 696 | 60 | 613 | 3 | 0.0 | 0.124 | 0.022 | 0.103 | MET |
| pla_h1 | 5.0 | 200.0 | 0.438 | +0.438 | 0.034 | 0 | 0 | 0 | 347 | 59 | 381 | 3 | 0.0 | 0.118 | 0.015 | 0.103 | MET |
| pla_h0p5 | 5.0 | 200.0 | 0.642 | +0.642 | 0.050 | 0 | 0 | 0 | 351 | 59 | 387 | 3 | 0.0 | 0.118 | 0.016 | 0.103 | MET |
| pla_h0p25 | 5.0 | 200.0 | 0.614 | +0.614 | 0.080 | 0 | 0 | 0 | 355 | 59 | 386 | 3 | 0.0 | 0.118 | 0.015 | 0.103 | MET |
| pla_h0p125 | 5.0 | 200.0 | 0.688 | +0.808 | 0.032 | 0 | 0 | 0 | 375 | 59 | 385 | 3 | 0.0 | 0.118 | 0.015 | 0.103 | MET |
| iexp | 5.0 | 200.0 | 0.557 | +0.557 | 0.092 | 0 | 0 | 0 | 520 | 59 | 493 | 2 | 0.0 | 0.121 | 0.018 | 0.103 | MET |
| full_online | 5.0 | 200.0 | 0.166 | +0.166 | 0.076 | 0 | 0 | 0 | 919 | 60 | 716 | 3 | 0.0 | 0.128 | 0.025 | 0.103 | MET |
| full_mask | 5.0 | 200.0 | 0.727 | +0.945 | 0.085 | 0 | 0 | 0 | 698 | 60 | 614 | 3 | 0.0 | 0.125 | 0.022 | 0.103 | MET |
| full_seed | 5.0 | 200.0 | 0.645 | +0.645 | 0.030 | 0 | 0 | 0 | 810 | 60 | 619 | 3 | 0.0 | 0.126 | 0.023 | 0.103 | MET |
| full_online_seed | 5.0 | 200.0 | 0.037 | +0.037 | 0.114 | 0 | 0 | 0 | 1033 | 60 | 722 | 3 | 0.0 | 0.128 | 0.025 | 0.103 | MET |
| pla_h0p5_nodsp | 5.0 | — | -3.588 | -3.588 | 0.125 | 86 | 86 | 0 | 1205 | 59 | 711 | 0 | 0.0 | 0.151 | 0.048 | 0.103 | VIOLATED |
| iexp_nodsp | 5.0 | — | -3.269 | -3.269 | 0.140 | 65 | 65 | 0 | 1290 | 59 | 730 | 0 | 0.0 | 0.149 | 0.046 | 0.103 | VIOLATED |
| full_p4p0 | 4.0 | — | -0.100 | -0.100 | 0.066 | 16 | 16 | 0 | 708 | 60 | 664 | 3 | 0.0 | 0.133 | 0.03 | 0.103 | VIOLATED |
| full_p3p5 | 3.5 | — | -0.395 | -0.059 | 0.035 | 34 | 3 | 0 | 717 | 60 | 646 | 3 | 0.0 | 0.137 | 0.033 | 0.103 | VIOLATED |
| full_p3p0 | 3.0 | — | -0.796 | -0.691 | 0.054 | 257 | 226 | 0 | 733 | 60 | 663 | 3 | 0.0 | 0.144 | 0.04 | 0.103 | VIOLATED |

布线后片内（reg-to-reg）最差路径（P0-2 独立报告，`syn/<变体>/timing_paths_reg2reg.rpt`）：

| 变体 | 片内WNS(ns) | 起点 | 终点 | 逻辑级数 | 数据路径(ns) |
|---|---|---|---|---|---|
| full | +0.816 | u_exp/g_pla.u_pla/s_e_reg/CLK | u_exp/g_pla.u_pla/e_q_reg[15]/R | 3 | 3.518 |
| pla_h1 | +0.438 | u_exp/g_pla.u_pla/s_e_reg/CLK | u_exp/g_pla.u_pla/e_q_reg[0]/R | 3 | 3.855 |
| pla_h0p5 | +0.642 | acc_reg[19]/C | u_recip/s_q_reg[11]/R | 4 | 3.738 |
| pla_h0p25 | +0.614 | u_exp/g_pla.u_pla/s_e_reg/CLK | u_exp/g_pla.u_pla/e_q_reg[1]/R | 3 | 3.772 |
| pla_h0p125 | +0.808 | u_mul/p_hi_reg/CLK | u_recip/rm_reg[23]/D | 8 | 3.904 |
| iexp | +0.557 | acc_reg[24]/C | u_recip/s_q_reg[17]/R | 3 | 3.863 |
| full_online | +0.166 | g_online.u_on/s20_reg[24]/C | u_recip/s_q_reg[11]/R | 5 | 4.237 |
| full_mask | +0.945 | u_mul/p_lo_d_reg[16]/C | u_recip/mul_b_reg[22]/D | 8 | 4.117 |
| full_seed | +0.645 | u_recip/idx_r_reg[3]/C | u_recip/rm_reg[17]/D | 4 | 4.294 |
| full_online_seed | +0.037 | acc_reg[1]/C | u_recip/idx_r_reg[1]/D | 5 | 4.901 |
| pla_h0p5_nodsp | -3.588 | u_mul/b1_reg[3]/C | u_mul/m_lo_reg[40]/D | 15 | 8.568 |
| iexp_nodsp | -3.269 | u_mul/b1_reg[1]/C | u_mul/m_lo_reg[40]/D | 14 | 8.230 |
| full_p4p0 | -0.100 | u_exp/g_pla.u_pla/e_q[15]_i_4_psdsp/C | u_exp/g_pla.u_pla/e_q_reg[11]/R | 3 | 3.577 |
| full_p3p5 | -0.059 | u_recip/wcnt_reg[1]/C | u_recip/rm_reg[21]/D | 8 | 3.529 |
| full_p3p0 | -0.691 | u_exp/g_pla.u_pla/s_e_reg/CLK | u_exp/g_pla.u_pla/e_q_reg[11]/R | 3 | 2.987 |

变体说明：

- `full`：主设计：PLA(h 运行时可配) + i-exp，全部运行时可配置
- `pla_h1`：仅 PLA，h=1（16 段）
- `pla_h0p5`：仅 PLA，h=0.5（32 段）
- `pla_h0p25`：仅 PLA，h=0.25（64 段）
- `pla_h0p125`：仅 PLA，h=0.125（128 段）
- `iexp`：仅 i-exp（无 ROM）
- `full_online`：主设计 + online 单 pass base-2 softmax（加分项，cfg_mode=3）
- `full_mask`：主设计 + Attention Mask 数据通路（P1-3，s_axis_tuser，EN_MASK=1）
- `full_seed`：主设计 + 尾数种子倒数（P1-4，SEED_LUT=1，NR iters 1~2）
- `full_online_seed`：online + 尾数种子倒数（P1-4，cfg_mode=3，iters=1~2）
- `pla_h0p5_nodsp`：仅 PLA h=0.5，禁用 DSP（纯 LUT 口径）
- `iexp_nodsp`：仅 i-exp，禁用 DSP（纯 LUT 口径）
- `full_p4p0`：主设计，约束 4.0 ns（250 MHz）
- `full_p3p5`：主设计，约束 3.5 ns（285.7 MHz）
- `full_p3p0`：主设计，约束 3.0 ns（333 MHz）
