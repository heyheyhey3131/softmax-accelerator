# 门级仿真 + SAIF 标注功耗（自动生成：scripts/run_power.py，变体 full）

布线后功能网表（syn/full/softmax_top_funcsim.v）在同一自校验 TB 下仿真（200 MHz，背靠背帧，iters=4），
仿真翻转率经 read_saif 标注到布线后设计，再 report_power。
“SAIF 匹配”取自 read_saif 的 Design nets matched，不是 report_power 里的网络总数；两者口径不同。
PLA 的 hcode=1 是项目规格书默认 h=0.5（仅对照）；hcode=2 是 h=0.25；hcode=3 是升级后的验收工作点 h=0.125。online 负载 cfg_mode=3。
这些数字是 Vivado 估算，不是上板实测。

| 负载 | 路线 | hcode | N | 分布 | 帧数 | 网表仿真(bit-exact) | 总功耗(W) | 动态(W) | 静态(W) | 置信度 | SAIF 匹配 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| pla_n128 | pla | 1 | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1837 of 1860 |
| pla_n8 | pla | 1 | 8 | attn | 600 | PASS | 0.121 | 0.018 | 0.103 | High | 1837 of 1860 |
| pla_n256 | pla | 1 | 256 | attn | 60 | PASS | 0.125 | 0.022 | 0.103 | High | 1837 of 1860 |
| iexp_n128 | iexp | 1 | 128 | attn | 120 | PASS | 0.126 | 0.023 | 0.103 | High | 1837 of 1860 |
| pla_n128_uniform | pla | 1 | 128 | uniform | 120 | PASS | 0.123 | 0.020 | 0.103 | High | 1837 of 1860 |
| pla_n128_h025 | pla | 2 | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1837 of 1860 |
| pla_n128_h0125 | pla | 3 | 128 | attn | 120 | PASS | 0.125 | 0.022 | 0.103 | High | 1837 of 1860 |

