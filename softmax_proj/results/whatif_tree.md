# 归约树“字面实现”的代价（自动生成：scripts/whatif_tree.py，仅综合后资源）

| 实验 | N | 位宽 | LUT | FF | 说明 |
|---|---|---|---|---|---|
| whatif_max_tree | 256 | 8 | 2304 | 4088 | max_tree：256×8b 寄存器缓冲 + 8 级比较树 |
| whatif_sum_tree | 256 | 17 | 4846 | 9189 | sum_tree：256×17b 寄存器缓冲 + 8 级加法树 |

对照：本设计整机（含 in_buf、两条 exp 路线、倒数、FIFO）实现后为 695 LUT / 613 FF；
其中流式 max 仅 1 个 8 bit 比较器 + 8 个触发器，流式求和仅 1 个 25 bit 加法器。

