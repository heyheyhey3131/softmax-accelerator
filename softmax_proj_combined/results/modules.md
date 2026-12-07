# 基线主设计分模块资源（实现后，syn/full/util_route_hier.rpt）

| 实例 | 功能 | LUT | 其中 LUTRAM | 其中 SRL | FF | DSP48E1 |
|---|---|---|---|---|---|---|
| softmax_top | 整机合计 | 693 | 56 | 4 | 613 | 3 |
| &nbsp;&nbsp;(softmax_top) | 顶层自身：FSM、计数器、acc、credit、cfg 锁存 | 39 | 0 | 2 | 110 | 0 |
| &nbsp;&nbsp;g_exp.u_exp | exp 单元合计（sub_clamp + 两条路线） | 397 | 0 | 2 | 340 | 1 |
| &nbsp;&nbsp;&nbsp;&nbsp;g_pla.u_pla | exp_pla：PLA 路线（ROM 240 项 + MAC，6 级） | 162 | 0 | 1 | 109 | 1 |
| &nbsp;&nbsp;&nbsp;&nbsp;g_iexp.u_iexp | exp_iexp：i-exp 路线（9 级） | 197 | 0 | 1 | 212 | 0 |
| &nbsp;&nbsp;u_in_buf | in_buf：256×8 分布式 RAM | 68 | 48 | 0 | 8 | 0 |
| &nbsp;&nbsp;u_recip | recip：LOD/种子表 + NR 时序机 | 114 | 0 | 0 | 87 | 0 |
