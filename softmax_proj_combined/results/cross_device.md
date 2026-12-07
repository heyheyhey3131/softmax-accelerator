# 跨版本与跨器件综合实现对照（自动生成：scripts/cross_device_check.py）

同一份 RTL 源码（`rtl/*.v`）与同一份 OOC 约束脚本（`scripts/synth.tcl`）在三组真实工具/器件组合下的布局布线结果对照：

- **本批主平台**：Vivado `2025.2`（SW Build `6299465`）+ Artix-7 `xc7a100tcsg324-1`（28 nm Artix-7 `-1`）

- **本批同 RTL 跨器件复跑**：Vivado `2025.2`（SW Build `6299465`）+ Kintex-7 `xc7k70tfbv676-1`（28 nm Kintex-7 `-1`）

- **历史跨版本跨器件参照**：Vivado `2019.2`（SW Build `2708876`）+ Zynq-7020 `xc7z020clg400-1`（`cd01f16` 归档，未含本轮 `softmax_recip` 重定时与 `s_axis_tready` 专用寄存器）

| 变体 | 约束(ns) | Vivado 2025.2 / Artix-7 (本批主平台) | Vivado 2025.2 / Kintex-7 (本批跨器件复跑) | Vivado 2019.2 / Zynq-7020 (历史跨版本参照) |
|---|---|---|---|---|
| full | 5.0 | 693 / 613 / 3 DSP, WNS +0.658 (MET) | 677 / 613 / 3 DSP, WNS +1.476 (MET) | 699 / 614 / 3 DSP, WNS +0.588 (MET) |
| full_p4p0 | 4.0 | 700 / 664 / 3 DSP, WNS -0.037 (VIOL) | 692 / 613 / 3 DSP, WNS +0.791 (MET) | 705 / 665 / 3 DSP, WNS -0.026 (VIOL) |
| v2_direct_seed2 | 5.0 | 486 / 318 / 2 DSP, WNS +0.706 (MET) | 442 / 294 / 2 DSP, WNS +1.323 (MET) | 426 / 304 / 2 DSP, WNS +0.582 (MET) |
| v2_direct_p4p0 | 4.0 | 502 / 351 / 2 DSP, WNS -0.347 (VIOL) | 483 / 318 / 2 DSP, WNS +0.550 (MET) | 438 / 337 / 2 DSP, WNS -0.094 (VIOL) |
| v2_online_nat | 5.0 | 573 / 437 / 2 DSP, WNS +0.390 (MET) | 558 / 437 / 2 DSP, WNS +1.287 (MET) | 576 / 398 / 2 DSP, WNS +0.388 (MET) |
| v2_online_nat_top1 | 5.0 | 723 / 507 / 2 DSP, WNS +0.159 (MET) | 707 / 507 / 2 DSP, WNS +1.539 (MET) | 640 / 467 / 2 DSP, WNS +0.414 (MET) |
| v2_full_mask_top1 | 5.0 | 1101 / 856 / 3 DSP, WNS +0.371 (MET) | 1082 / 856 / 3 DSP, WNS +1.290 (MET) | 1108 / 863 / 3 DSP, WNS +0.340 (MET) |

结论：全部 5 个 200 MHz 核心变体在 **Artix-7 / Kintex-7 / Zynq-7020** 三颗 7-Series 器件与 **Vivado 2019.2 / 2025.2** 两个大版本下均满足 200 MHz 时序收敛（`input_delay_missing = 0`，0 约束警告）；在更高速的 Kintex-7 `-1` 上，250 MHz（4.0 ns）探索点表现显著优于 Artix-7 `-1`（`full_p4p0` 与 `v2_direct_p4p0` 实测结果见上表）。
