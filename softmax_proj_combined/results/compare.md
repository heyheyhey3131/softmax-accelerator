# 三级对比（自动生成：scripts/make_tables.py）

## 1. CPU 基线 vs 基线/v2 硬件设计（N=128）

| 实现 | 平台 | 吞吐 Melem/s | GOPS | 功耗 (W) | pJ/op(总/动) | GOPS/W(总/动) |
|---|---|---|---|---|---|---|
| CPU A) FP32 numpy | 12th Gen Intel(R) Core(TM) i5-1240P | 69.9（中位 61.7） | 0.280 | 28（标称 PBP 假设，非实测） | 100111 | 0.010 |
| CPU B) 定点复现(FP32, h=0.125) | 12th Gen Intel(R) Core(TM) i5-1240P | 15.9（中位 14.4） | 0.064 | 28（标称 PBP 假设，非实测） | 439399 | 0.002 |
| CPU C) golden 整数(int64, h=0.125) | 12th Gen Intel(R) Core(TM) i5-1240P | 8.9（中位 8.0） | 0.035 | 28（标称 PBP 假设，非实测） | 790187 | 0.001 |
| CPU D) v2 直查 LUT+2NR(int64) | 12th Gen Intel(R) Core(TM) i5-1240P | 23.8（中位 21.7） | 0.095 | 28（标称 PBP 假设，非实测） | 293791 | 0.003 |
| 基线 full（PLA h=0.125, 4NR, 200 MHz） | xc7z020clg400-1，693 LUT / 614 FF / 3 DSP | 56.6 | 0.227 | 0.125（总）/ 0.022（动态） | 552 / 97 | 1.81 / 10.3 |
| v2 直查 95-LUT + 2 步 NR（200 MHz） | xc7z020clg400-1，425 LUT / 304 FF / 2 DSP | 60.7 | 0.243 | 0.116（总）/ 0.014（动态） | 478 / 58 | 2.09 / 17.3 |
| v2 自然底 Online + 2 步 NR（200 MHz） | xc7z020clg400-1，567 LUT / 398 FF / 2 DSP / 0.5 BRAM | 86.8 | 0.347 | 0.119（总）/ 0.016（动态） | 343 / 46 | 2.92 / 21.7 |
| v2 自然底 Online + 1 步 NR（200 MHz） | xc7z020clg400-1，567 LUT / 398 FF / 2 DSP / 0.5 BRAM | 89.8 | 0.359 | 0.119（总）/ 0.016（动态） | 331 / 45 | 3.02 / 22.5 |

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

