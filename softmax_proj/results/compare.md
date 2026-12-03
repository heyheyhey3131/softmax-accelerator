# 三级对比（自动生成：scripts/make_tables.py）

## 1. CPU 基线 vs 本设计（N=128）

| 实现 | 平台 | 吞吐 Melem/s | GOPS | 功耗 (W) | pJ/op | GOPS/W |
|---|---|---|---|---|---|---|
| CPU A) FP32 numpy | 12th Gen Intel(R) Core(TM) i5-1240P | 58.2 | 0.233 | 28（标称 PBP，非实测） | 120363 | 0.008 |
| CPU B) 定点复现(FP32 执行) | 12th Gen Intel(R) Core(TM) i5-1240P | 16.5 | 0.066 | 28（标称 PBP，非实测） | 424942 | 0.002 |
| CPU C) golden 整数(int64) | 12th Gen Intel(R) Core(TM) i5-1240P | 9.1 | 0.036 | 28（标称 PBP，非实测） | 767304 | 0.001 |
| 本设计（PLA，N=128，200 MHz） | xc7z020-1，694 LUT / 613 FF / 3 DSP | 56.6 | 0.227 | 0.125（总，向量无关估算） | 552 | 1.81 |
| 本设计（同上，仅动态功耗口径） | 同上 | 56.6 | 0.227 | 0.022（动态） | 97 | 10.3 |

## 2. 已发表工作（数字直接引自资料包 §8.1，未复测；工艺/位宽/功能范围各不相同）

| 作品 | 工艺 / 平台 | 频率 | 资源 / 面积 | 能效 / 效率 | 精度 |
|---|---|---|---|---|---|
| Electronics 2025 (Kim et al.) | VU37P FPGA | 50 MHz | 22,654 LUT / 128 DSP / 4,345 FF（32 PE，含 LayerNorm，32 bit 通路） | Softmax 7.6×CPU / 4.6×GPU | <1% 分类精度损失（h≤4,N≥3） |
| TEA-S 2023 | 90 nm ASIC | 0.5 GHz | 3052.43 µm² | 487.51 Gps/(mm²·mW) | <2% |
| ITA 2023 | 22 nm FDSOI 0.8 V | — | — | 16.9 TOPS/W；5.93 TOPS/mm²（整个注意力加速器） | MAE 4.6e−3 |
| Softermax 2021 | 7 nm FinFET | — | 0.90× 面积 | 2.35× 能效 | <0.5% |
| ReHIT 2025 | TSMC 28 nm | — | — | 1.34 GOPS/W；3.97 GOPS/mm²（FP16/32/64） | 0.78 ULP |
| APCCAS 2025 | ZCU104 FPGA | — | DSP −75% / LUT −43% | — | ≤1.2% |
| ScienceChina 2024 | — | — | Softmax 面积 −23.45% | Softmax 功耗 −17.39% | 可忽略 |

