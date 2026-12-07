# 三级对比（自动生成：scripts/make_tables.py）

## 1. CPU 基线 vs 基线/v2 硬件设计（N=128）

硬件行的功耗为各变体的向量无关估算值；CPU 行 B/C 为两遍 PLA 路线的 Python/numpy 实现，D–F 为 v2 同算法 numpy 实现，G–J 为手工编写的原生 C（`-O3 -march=native` 编译）单线程实现且 H–J 全行与定点 golden 逐位一致。跨算法、同算法 numpy 与同算法原生 C 的吞吐及能效比值在 5.5 中分开列出。

| 实现 | 平台 | 吞吐 Melem/s | GOPS | 功耗 (W) | pJ/op(总/动) | GOPS/W(总/动) |
|---|---|---|---|---|---|---|
| CPU A) FP32 numpy | 12th Gen Intel(R) Core(TM) i7-12700H | 166.2（中位 155.1） | 0.665 | 45（标称 PBP 假设，非实测） | 67674 | 0.015 |
| CPU B) 两遍 PLA 定点算法的 FP32 复现(h=0.125, 4NR) | 12th Gen Intel(R) Core(TM) i7-12700H | 23.4（中位 22.9） | 0.094 | 45（标称 PBP 假设，非实测） | 480480 | 0.002 |
| CPU C) golden 整数(int64, PLA h=0.125, 4NR) | 12th Gen Intel(R) Core(TM) i7-12700H | 14.3（中位 13.9） | 0.057 | 45（标称 PBP 假设，非实测） | 786159 | 0.001 |
| CPU D) v2 直查 LUT+2NR(numpy int64)，与 v2_direct_seed2 同算法 | 12th Gen Intel(R) Core(TM) i7-12700H | 40.5（中位 39.2） | 0.162 | 45（标称 PBP 假设，非实测） | 277980 | 0.004 |
| CPU E) v2 自然底单遍 online+2NR(numpy int64)，与 v2_online_nat 同算法 | 12th Gen Intel(R) Core(TM) i7-12700H | 15.0（中位 14.2） | 0.060 | 45（标称 PBP 假设，非实测） | 751822 | 0.001 |
| CPU F) v2 自然底单遍 online+1NR(numpy int64)，与 v2_online_nat 同算法 | 12th Gen Intel(R) Core(TM) i7-12700H | 14.8（中位 14.2） | 0.059 | 45（标称 PBP 假设，非实测） | 762580 | 0.001 |
| CPU G) 原生 C (-O3) FP32 safe softmax | 12th Gen Intel(R) Core(TM) i7-12700H | 22.2（中位 21.4） | 0.089 | 45（标称 PBP 假设，非实测） | 507860 | 0.002 |
| CPU H) 原生 C (-O3) v2 直查 LUT+2NR（全行 bit-exact） | 12th Gen Intel(R) Core(TM) i7-12700H | 829.0（中位 814.6） | 3.316 | 45（标称 PBP 假设，非实测） | 13570 | 0.074 |
| CPU I) 原生 C (-O3) v2 自然底单遍 online+2NR（全行 bit-exact） | 12th Gen Intel(R) Core(TM) i7-12700H | 208.3（中位 199.1） | 0.833 | 45（标称 PBP 假设，非实测） | 54010 | 0.019 |
| CPU J) 原生 C (-O3) v2 自然底单遍 online+1NR（全行 bit-exact） | 12th Gen Intel(R) Core(TM) i7-12700H | 208.0（中位 201.0） | 0.832 | 45（标称 PBP 假设，非实测） | 54075 | 0.018 |
| 基线 full（PLA h=0.125, 4NR, 200 MHz） | xc7a100tcsg324-1，693 LUT / 613 FF / 3 DSP | 56.6 | 0.227 | 0.106（总）/ 0.022（动态） | 468 / 97 | 2.14 / 10.3 |
| v2 直查 95-LUT + 2 步 NR（200 MHz） | xc7a100tcsg324-1，486 LUT / 318 FF / 2 DSP | 60.7 | 0.243 | 0.098（总）/ 0.014（动态） | 404 / 58 | 2.48 / 17.3 |
| v2 自然底 Online + 2 步 NR（200 MHz） | xc7a100tcsg324-1，573 LUT / 437 FF / 2 DSP / 0.5 BRAM | 86.8 | 0.347 | 0.106（总）/ 0.022（动态） | 305 / 63 | 3.27 / 15.8 |
| v2 自然底 Online + 1 步 NR（200 MHz） | xc7a100tcsg324-1，573 LUT / 437 FF / 2 DSP / 0.5 BRAM | 89.8 | 0.359 | 0.106（总）/ 0.022（动态） | 295 / 61 | 3.39 / 16.3 |

## 2. 已发表工作（引自公开文献，工艺/位宽/功能范围不同，不可直接绝对值排序）

| 作品 | 工艺 / 平台 | 频率 | 资源 / 面积 | 能效 / 效率 | 精度 |
|---|---|---|---|---|---|
| Electronics 2025 (Kim et al.) | VU37P FPGA | 50 MHz | 22,654 LUT / 128 DSP / 4,345 FF（32 PE，含 LayerNorm，32 bit 通路） | Softmax 7.6×CPU / 4.6×GPU | <1% 分类精度损失（h≤4,N≥3） |
| TEA-S 2023 | 90 nm ASIC | 0.5 GHz | 3052.43 µm² | 487.51 Gps/(mm²·mW) | <2% |
| ITA 2023 | 22 nm FDSOI 0.8 V | — | — | 16.9 TOPS/W；5.93 TOPS/mm²（整个注意力加速器） | MAE 4.6e−3 |
| Softermax 2021 | 7 nm FinFET | — | 0.90× 面积 | 2.35× 能效 | <0.5% |
| ReHIT 2025 | TSMC 28 nm | — | — | 1.34 GOPS/W；3.97 GOPS/mm²（FP16/32/64） | 0.78 ULP |
| APCCAS 2025 | ZCU104 FPGA | — | DSP −75% / LUT −43% | — | ≤1.2% |
| ScienceChina 2024 | — | — | Softmax 面积 −23.45% | Softmax 功耗 −17.39% | 可忽略 |

