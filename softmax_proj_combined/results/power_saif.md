# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 full）

布线后功能网表（syn/full/softmax_top_funcsim.v）在同一自校验 TB 下背靠背仿真（200 MHz），经 `read_saif` 标注翻转率后 `report_power` 估算（非上板实测）。

| 负载 | 路线 | hcode | iters | N | 分布 | 帧数 | 网表仿真 | 总功耗(W) | 动态(W) | 静态(W) | 置信度 | SAIF 匹配 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| pla_n128 | pla | 1 | 4 | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1836 of 1859 |
| pla_n8 | pla | 1 | 4 | 8 | attn | 600 | PASS | 0.121 | 0.018 | 0.103 | High | 1836 of 1859 |
| pla_n256 | pla | 1 | 4 | 256 | attn | 60 | PASS | 0.125 | 0.022 | 0.103 | High | 1836 of 1859 |
| iexp_n128 | iexp | 1 | 4 | 128 | attn | 120 | PASS | 0.126 | 0.023 | 0.103 | High | 1836 of 1859 |
| pla_n128_uniform | pla | 1 | 4 | 128 | uniform | 120 | PASS | 0.123 | 0.020 | 0.103 | High | 1836 of 1859 |
| pla_n128_h025 | pla | 2 | 4 | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1836 of 1859 |
| pla_n128_h0125 | pla | 3 | 4 | 128 | attn | 120 | PASS | 0.125 | 0.023 | 0.103 | High | 1836 of 1859 |

