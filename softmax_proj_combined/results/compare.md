# 三级对比（自动生成：scripts/make_tables.py）

## 1. CPU 基线 vs 基线/v2 硬件设计（N=128）

硬件行的功耗为各变体的向量无关估算值；CPU 行 B/C 是两遍 PLA 路线的软件，D 与 `v2_direct_seed2` 同算法，E/F 与 `v2_online_nat` 同算法（逐位一致）。跨算法的比值与同算法的比值在 5.5 的公平性说明中分开列出。

| 实现 | 平台 | 吞吐 Melem/s | GOPS | 功耗 (W) | pJ/op(总/动) | GOPS/W(总/动) |
|---|---|---|---|---|---|---|
| CPU A) FP32 numpy | 12th Gen Intel(R) Core(TM) i5-1240P | 99.0（中位 65.7） | 0.396 | 28（标称 PBP 假设，非实测） | 70680 | 0.014 |
| CPU B) 两遍 PLA 定点算法的 FP32 复现(h=0.125, 4NR) | 12th Gen Intel(R) Core(TM) i5-1240P | 16.8（中位 15.6） | 0.067 | 28（标称 PBP 假设，非实测） | 417447 | 0.002 |
| CPU C) golden 整数(int64, PLA h=0.125, 4NR) | 12th Gen Intel(R) Core(TM) i5-1240P | 9.6（中位 8.9） | 0.038 | 28（标称 PBP 假设，非实测） | 727725 | 0.001 |
| CPU D) v2 直查 LUT+2NR(int64)，与 v2_direct_seed2 同算法 | 12th Gen Intel(R) Core(TM) i5-1240P | 27.4（中位 23.7） | 0.110 | 28（标称 PBP 假设，非实测） | 255020 | 0.004 |
| CPU E) v2 自然底单遍 online+2NR(int64)，与 v2_online_nat 同算法 | 12th Gen Intel(R) Core(TM) i5-1240P | 7.2（中位 7.0） | 0.029 | 28（标称 PBP 假设，非实测） | 978157 | 0.001 |
| CPU F) v2 自然底单遍 online+1NR(int64)，与 v2_online_nat 同算法 | 12th Gen Intel(R) Core(TM) i5-1240P | 7.2（中位 7.0） | 0.029 | 28（标称 PBP 假设，非实测） | 970751 | 0.001 |
| 基线 full（PLA h=0.125, 4NR, 200 MHz） | xc7z020clg400-1，699 LUT / 614 FF / 3 DSP | 56.6 | 0.227 | 0.124（总）/ 0.022（动态） | 547 / 97 | 1.83 / 10.3 |
| v2 直查 95-LUT + 2 步 NR（200 MHz） | xc7z020clg400-1，426 LUT / 304 FF / 2 DSP | 60.7 | 0.243 | 0.116（总）/ 0.013（动态） | 478 / 54 | 2.09 / 18.7 |
| v2 自然底 Online + 2 步 NR（200 MHz） | xc7z020clg400-1，576 LUT / 398 FF / 2 DSP / 0.5 BRAM | 86.8 | 0.347 | 0.119（总）/ 0.016（动态） | 343 / 46 | 2.92 / 21.7 |
| v2 自然底 Online + 1 步 NR（200 MHz） | xc7z020clg400-1，576 LUT / 398 FF / 2 DSP / 0.5 BRAM | 89.8 | 0.359 | 0.119（总）/ 0.016（动态） | 331 / 45 | 3.02 / 22.5 |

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

