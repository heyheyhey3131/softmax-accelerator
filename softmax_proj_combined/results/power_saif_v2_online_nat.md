# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 v2_online_nat）

布线后功能网表（syn/v2_online_nat/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（200 MHz），经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。

| 负载 | 路线 | hcode | iters | N | 分布 | 帧数 | 网表仿真 | 总功耗(W) | 动态(W) | 静态(W) | 置信度 | SAIF 匹配 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| v2_nat_n8 | online_nat | 3 | 2 | 8 | attn | 600 | PASS | 0.116 | 0.014 | 0.103 | High | 1285 of 1308 |
| v2_nat_n49 | online_nat | 3 | 2 | 49 | attn | 240 | PASS | 0.121 | 0.018 | 0.103 | High | 1285 of 1308 |
| v2_nat_n128 | online_nat | 3 | 2 | 128 | attn | 120 | PASS | 0.123 | 0.020 | 0.103 | High | 1285 of 1308 |
| v2_nat_n128_it1 | online_nat | 3 | 1 | 128 | attn | 120 | PASS | 0.123 | 0.020 | 0.103 | High | 1285 of 1308 |
| v2_nat_n256 | online_nat | 3 | 2 | 256 | attn | 60 | PASS | 0.123 | 0.020 | 0.103 | High | 1285 of 1308 |

