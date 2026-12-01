# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py）

布线后功能网表（syn/full/softmax_top_funcsim.v）在同一自校验 TB 下仿真（200 MHz，背靠背帧，iters=4），
仿真翻转率经 read_saif 标注到布线后设计，再 report_power。

| 负载 | 路线 | N | 分布 | 帧数 | 网表仿真(bit-exact) | 总功耗(W) | 动态(W) | 静态(W) | 置信度 | SAIF 匹配 |
|---|---|---|---|---|---|---|---|---|---|---|
| pla_n128 | pla | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1836 of 1859 |
| pla_n8 | pla | 8 | attn | 600 | PASS | 0.121 | 0.018 | 0.103 | High | 1836 of 1859 |
| pla_n256 | pla | 256 | attn | 60 | PASS | 0.125 | 0.022 | 0.103 | High | 1836 of 1859 |
| iexp_n128 | iexp | 128 | attn | 120 | PASS | 0.126 | 0.023 | 0.103 | High | 1836 of 1859 |
| pla_n128_uniform | pla | 128 | uniform | 120 | PASS | 0.123 | 0.020 | 0.103 | High | 1836 of 1859 |

