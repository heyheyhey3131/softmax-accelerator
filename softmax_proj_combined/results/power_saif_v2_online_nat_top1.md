# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 v2_online_nat_top1）

布线后功能网表（syn/v2_online_nat_top1/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（200 MHz），经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。latency / 帧周期取自各负载自己的门级仿真日志，能效按该周期计算：`ops/s = f_clk × N × 4 / 帧周期`。

| 负载 | 路线 | hcode | iters | N | 掩码 | 分布 | 帧数 | 网表仿真 | latency(拍) | 帧周期(拍) | 总功耗(W) | 动态(W) | 静态(W) | pJ/op(总) | GOPS/W(总) | pJ/op(动态) | GOPS/W(动态) | 置信度 | SAIF 匹配 | 门禁 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| v2_nat_top1_n128 | online_nat | 3 | 2 | 128 | 否 | attn | 120 | PASS | 296 | 297 | 0.125 | 0.022 | 0.103 | 362.5 | 2.76 | 63.8 | 15.67 | High | 1451 of 1474 | OK |

