# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 full_online）

布线后功能网表（syn/full_online/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（200 MHz），经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。

| 负载 | 路线 | hcode | iters | N | 分布 | 帧数 | 网表仿真 | 总功耗(W) | 动态(W) | 静态(W) | 置信度 | SAIF 匹配 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| online_n128 | online2 | 0 | 4 | 128 | attn | 120 | PASS | 0.127 | 0.024 | 0.103 | High | 2214 of 2237 |

