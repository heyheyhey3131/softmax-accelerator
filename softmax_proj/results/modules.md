# 主设计分模块资源（实现后，syn/full/util_route_hier.rpt）

| 实例 | 功能 | LUT | 其中 LUTRAM | 其中 SRL | FF | DSP48E1 |
|---|---|---|---|---|---|---|
| softmax_top | 整机合计 | 696 | 56 | 4 | 613 | 3 |
| &nbsp;&nbsp;(softmax_top) | 顶层自身：FSM、计数器、acc、credit、cfg 锁存 | 49 | 0 | 2 | 106 | 0 |
| &nbsp;&nbsp;u_exp | exp 单元合计（sub_clamp + 两条路线） | 403 | 0 | 2 | 344 | 1 |
| &nbsp;&nbsp;&nbsp;&nbsp;(u_exp) | 路线选择 mux | 9 | 0 | 0 | 0 | 0 |
| &nbsp;&nbsp;&nbsp;&nbsp;g_iexp.u_iexp | exp_iexp：i-exp 路线（9 级） | 197 | 0 | 1 | 216 | 0 |
| &nbsp;&nbsp;&nbsp;&nbsp;g_pla.u_pla | exp_pla：PLA 路线（ROM 240 项 + MAC，6 级） | 165 | 0 | 1 | 109 | 1 |
| &nbsp;&nbsp;&nbsp;&nbsp;u_sub | sub_clamp：x−max、域判定 | 32 | 0 | 0 | 19 | 0 |
| &nbsp;&nbsp;u_fifo | out_fifo：32×9 输出 FIFO | 29 | 8 | 0 | 22 | 0 |
| &nbsp;&nbsp;u_in_buf | in_buf：256×8 输入缓冲 | 68 | 48 | 0 | 8 | 0 |
| &nbsp;&nbsp;u_max | max：流式最大值 | 13 | 0 | 0 | 8 | 0 |
| &nbsp;&nbsp;u_mul | mul25：共享乘法器 | 26 | 0 | 0 | 27 | 2 |
| &nbsp;&nbsp;u_recip | recip：LOD + NR 时序机 | 107 | 0 | 0 | 87 | 0 |
| &nbsp;&nbsp;u_requant | requant：饱和 | 3 | 0 | 0 | 11 | 0 |
