# 《先进数字集成电路设计》课程设计报告 · 题 13

# 面向 Transformer 的 Softmax 算子定点加速电路（v2 协同优化版）

- 题目：设计大模型相关算法的典型算子加速电路关键模块（base×1.4）——Softmax 单算子加速器
- 规格：INT8 输入（S=1/8），N=1…256 运行时可配置，safe softmax，Q0.8 输出，AXI4-Stream 接口
- 完成方式：小组完成，共 4 人（每位组员的具体贡献见 6.3，AI 使用声明见 6.2）；报告生成日期：{{v:date}}
- 工程目录：`softmax_proj_combined/`（RTL、TB、定点参考模型、脚本、日志、报告源文件）；本报告全部实测数据由 `scripts/build_report.py` 从仿真与 Vivado 报告自动填入

**小组成员**（学号为 11 位数字）

| 序号 | 姓名 | 学号 |
|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} |

## 摘要

Softmax 是 Transformer 注意力机制中随序列长度二次增长的关键非线性算子，包含逐元素指数运算与行级归一化除法，通用处理器执行效率受多遍访存与超越函数开销限制。本设计面向 INT8（`S=1/8`）到 Q0.8 的 safe softmax，在完整保留并验证基线多模式架构（分段线性 PLA `h∈{1,0.5,0.25,0.125}`、无 ROM `i-exp`、LOD 4 步 Newton–Raphson 倒数及 base-2 单遍 online）的基础上，针对基线实测暴露的合法输入精度反例、指数乘加 DSP 开销、42 拍倒数延迟及 base-2 函数偏移四项核心瓶颈，完成了三项算法—硬件协同升级：

1. **95 项直查 Exp LUT（`rtl/softmax_exp_lut.v`）**：利用 INT8 差值 `d = x_max − x ∈ [0,255]` 且 `d ≥ 95` 时 Q0.16 指数恒为 0 的性质，用 2 级纯 LUT-ROM 替代 6 级 PLA 乘加与 1×DSP48E1，在全部 256 个差值点上与 `h=0.125` 0 误差逐位一致，彻底消除原 `h=0.25` 在合法输入 `N=128/236` 上的超 1 LSB 反例（`1.0279 / 1.2867 LSB → 0.1179 / 0.2867 LSB`）。
2. **64×16-bit 无减法种子表 + 1~2 步 NR 倒数（`rtl/softmax_recip.v`, `USE_SEED_LUT=1`）**：按规格化尾数高 6 位索引 64 项右端点种子并向下取整至 `256 (=2^8)` 的倍数，因 `sh = floor(log2(s_q)) − 16 ∈ [0,8]` 且 `seed−1` 低 8 位恒为 `8'hFF`，ROM 仅占 **64×16-bit = 1,024 bit**，硬件以纯右移 `({seed_hi, 8'hFF} >> sh)` 直接生成 `rm0 = r0 − 1`（零 24-bit 减法器、无额外流水拍）。全范围 `33,488,896` 个 25-bit 分母穷举验证 0 下溢、0 溢出：**`iters=2`（`{{v:s_recip_v2}}` 拍，省 20 拍）**最坏相对误差 `3.046×10⁻⁵`（全局舍入前误差严格 `< 0.486 LSB`）；**`iters=1`（`{{v:s_recip_v2_it1}}` 拍，省 30 拍）**最坏相对误差 `2.521×10⁻⁴`（`0.065 LSB@p=1`），实测回归与扫描集亦保持 `≤ 1.00 LSB`。
3. **自然底单遍 Online Softmax（`rtl/softmax_online_nat.v`, `EN_ONLINE=2`）**：将自然指数预拆为 `e^(q/8) = 2^k · M`（`1 ≤ M < 2`，`k ∈ [-24, +22]`，6-bit 指数差最大 `46`），LOAD 与 OUT 互斥复用同一张 `256×26-bit` 单口 ROM（自动映射 1 块 `RAMB18E1`、`0.5 BRAM`），无需修改函数定义或上游微调即可直接对自然底 FP64 Softmax 保持 `MAX ≤ 1.00 LSB`。
4. **全模式 Attention Mask 数据通路（`EN_MASK=1`）**：引入 1-bit `s_axis_tuser`（1=有效、0=屏蔽）与 9-bit `in_buf`，完整覆盖 PLA、`i-exp`、Direct 95-LUT 及自然底 Online 四条路线；被屏蔽项不参与 max/累加/重归一且强制输出 0，全屏蔽行通过 `any_valid=0` 显式触发除零保护并输出全 0，资源增量极小且完成门级 SAIF 实测。

主要实测结果（全部在同机 Vivado {{v:vivado_ver}}、`{{v:fpga_part}}`（{{v:fpga_family}}）与 xsim 下同批次真实跑通）：

- **功能与精度**：全量回归共 `{{v:reg_groups}}` 个顶层组（含 `v2_mask`）+ 3 项单元测试、`{{v:reg_vectors}}` 条向量、`{{v:reg_elems}}` 个输出元素，结果**{{v:reg_ok}}**（含定向合法对抗反例、`N=49` Swin 窗口及全模式 Attention Mask）；门级布线后网表在 **7 个变体 / `{{v:gate_loads}}` 组负载共 `{{v:gate_frames}}` 帧**背靠背仿真下**{{v:gate_ok}}**。v2 推荐两遍版（`v2_direct_seed2`）与自然底单遍版（`v2_online_nat`）对高精度自然底 FP64 Softmax 均满足 `MAX ≤ 1.00 LSB`、并列感知 `top-1 = 100.00%`；下游 `O = P·V` 注意力输出保持 `0.99987–0.99999` 余弦相似度。
- **实现与时序**：200 MHz（5.0 ns，OOC 20% 外部延迟预算，输入 delay 缺失为 0）全部核心及掩码变体收敛：基线 `full` 占 `{{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP`（`OOC WNS={{v:wns}} ns`，片内 `reg-to-reg WNS={{v:int_wns}} ns`）；**`v2_direct_seed2` 仅占 `{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP / {{v:bram_v2d}} BRAM`**（相对 `full` LUT 降 `{{v:v2d_lut_save}}`、FF 降 `{{v:v2d_ff_save}}`、省 1 个 DSP，`OOC WNS={{v:wns_v2d}} ns`，片内 `WNS={{v:int_wns_v2d}} ns`，估算片内 Fmax `{{v:int_fmax_v2d}} MHz`）；**`v2_online_nat` 仅占 `{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM`**（`OOC/INT WNS={{v:wns_v2n}} ns`）；启用 `EN_MASK=1` 后 `v2_direct_mask`（`{{v:lut_v2dm}} LUT`，`{{v:d_lut_v2dm}} LUT`）与 `v2_online_nat_mask`（`{{v:lut_v2nm}} LUT`，`{{v:d_lut_v2nm}} LUT`）均 200 MHz 零违例收敛。
- **性能与功耗**：200 MHz 下，`v2_direct_seed2` 将 `N=8` 短向量帧周期从 `{{v:per_pla_8}}` 拍缩至 **`{{v:per_v2d_8}}` 拍（`iters=2`，−{{v:v2d_save_8}}）** / **`{{v:per_v2d1_8}}` 拍（`iters=1`，−{{v:v2d1_save_8}}）**，SAIF 动态功耗低至 `{{v:saif_v2d_dyn_128}} W`；`v2_online_nat` 将 `N=128` 帧周期缩至 **`{{v:per_v2n_128}}` 拍（`iters=2`，`{{v:melem_v2n_128}} Melem/s`）** / **`{{v:per_v2n1_128}}` 拍（`iters=1`，缩短 `{{v:v2n1_save_128}}`，吞吐 `{{v:v2n1_gain_128}}×`，达 `{{v:melem_v2n1_128}} Melem/s`；`N=256` 达 `{{v:melem_v2n1_256}} Melem/s`）**，SAIF 动态功耗 `{{v:saif_v2n_dyn_128}} W`。

### 验收配置表

| 项 | 基线验收点（兼容原 `golden_model.py`） | v2 推荐两遍版（低面积/低功耗） | v2 自然底单遍版（高吞吐） |
|---|---|---|---|
| 构建变体 | `full`（`FIX_MODE=-1, USE_SEED_LUT=0`） | `v2_direct_seed2`（`FIX_MODE=2, USE_SEED_LUT=1`） | `v2_online_nat`（`FIX_MODE=3, EN_ONLINE=2, USE_SEED_LUT=1`） |
| 运行配置 | `cfg_mode=0, cfg_h=3 (h=0.125), cfg_iters=4` | `cfg_mode=2, cfg_iters=2`（可选低延迟 `iters=1`） | `cfg_mode=3, cfg_iters=2`（可选高吞吐 `iters=1`） |
| 参考模型 | `model/golden_model.py`（逐位一致） | `model/golden_v2.py`（逐位一致） | `model/golden_v2.py`（逐位一致） |
| 轨 2 浮点参照 | 自然底 FP64 Softmax | 自然底 FP64 Softmax | 自然底 FP64 Softmax |
| 实测资源（`{{v:fpga_part}}`） | {{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP / {{v:bram}} BRAM | **{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP / {{v:bram_v2d}} BRAM**（+Mask: {{v:lut_v2dm}} LUT） | **{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM**（+Mask: {{v:lut_v2nm}} LUT） |
| N=8 / 128 背靠背帧周期 | {{v:per_pla_8}} / {{v:per_pla_128}} 拍 | **{{v:per_v2d_8}} / {{v:per_v2d_128}} 拍**（1NR: **{{v:per_v2d1_8}} / {{v:per_v2d1_128}}**） | **{{v:per_v2n_8}} / {{v:per_v2n_128}} 拍**（1NR: **{{v:per_v2n1_8}} / {{v:per_v2n1_128}}**） |
| N=128 吞吐 @ 200 MHz | {{v:melem_pla_128}} Melem/s | {{v:melem_v2d_128}} Melem/s | **{{v:melem_v2n_128}} Melem/s**（1NR: **{{v:melem_v2n1_128}} Melem/s**） |
| 全域合法对抗用例精度 | MAX ≤ 1.00 LSB，并列感知 top-1 100% | MAX ≤ 1.00 LSB，并列感知 top-1 100% | MAX ≤ 1.00 LSB，并列感知 top-1 100% |

---

## 1 背景与现状

### 1.1 算法类别与发展：从分类头单次 Softmax 到注意力行级 Softmax

卷积神经网络（CNN）时代，计算量集中在卷积与全连接的规则矩阵乘加（GEMM），Softmax 仅出现在网络末端分类头，对总延迟几乎无贡献。进入 Transformer（BERT、GPT、ViT、Swin）时代后，自注意力层对每个 head 计算 N×N 得分矩阵 QKᵀ/√d_k 后，须对**每一行**执行 Softmax 归一化再与 V 相乘，使其从“单次推理 1 次”演变为“每层 × 每 head × 每行 1 次”，长度直接与序列长度 N 绑定。随着上下文长度拓展至 4K–128K，以及 LayerNorm/RMSNorm 等行级归约非线性算子的普遍使用，非线性算子在推理延迟与芯片面积中的占比已不可忽略。

### 1.2 算子位置与复杂度

工程实现普遍采用数值稳定的 safe softmax：

`softmax(x)_i = exp(x_i − m) / Σ_j exp(x_j − m)`，其中 `m = max_j x_j`

多头注意力的 Softmax 元素复杂度为 O(hN²)。它与 GEMM 的本质差异在于：（1）行级数据相关归约（max 与 Σ）造成多遍数据流；（2）逐元素 exp 与整行求倒数在通用处理器上指令周期长；（3）中间值动态范围大，定点化须严格控制截断、舍入与溢出边界。

### 1.3 文献占比证据与硬件加速现状回顾

公开文献（详见 1.5 检索核对表）表明：GPU 上长序列（8192 tokens）推理时 Softmax 延迟占比可超 30%（Kim et al., Electronics 2025）；TPU 曾为计算量占比不足 1% 的非线性算子分配约 20% 硬件面积（TEA-S, IEEE TCAS-II 2023）；在解码阶段 GEMM 受访存带宽限制后，非线性算子相对占比进一步升高。现有硬件加速架构主要分五条技术路线：

| 路线 | 代表工作 | 核心做法 | 工程特点 |
|---|---|---|---|
| 固定域分段线性（PLA） | Electronics 2025；TEA-S 2023 | x∈[−16,0] 均匀分段，ROM(w,b) + 一次 MAC | 结构规则、步长可配；当输入网格等于步长时退化为直查表 |
| ln2 范围缩减 + 多项式 | I-BERT (`i-exp`, ICML 2021) | x=−z·ln2+p，二阶多项式 + 右移 z | 无 ROM 纯整数；需常数除法与二次乘加 |
| base-2 替换 + online 单遍 | Softermax (DAC 2021)；Milakov & Gimelshein (2018) | 用 2^x 替代 e^x，单遍维护 running max/sum，移位重归一 | 省去独立 EXP 遍；但改变了函数语义（等价于 softmax(x·ln2)） |
| 查找表 / 对数域去除法 | Micromachines 2026；ITA (ISLPED 2023)；ScienceChina 2024 | 分块 LUT、对数域减法或移位近似除法 | 面积小；高精度或大动态范围下表体积增长快 |
| 高精度迭代 | ReHIT (IEEE TVLSI 2025) | 高基迭代 + Taylor（FP16/32/64） | 0.78 ULP 级精度，面向浮点，Q0.8 下过设计 |

### 1.4 本机实测加速必要性佐证

在本机（{{v:cpu_name}}，numpy {{v:cpu_numpy}}，单线程）通过 `scripts/baseline_cpu.py` 实测：FP32 safe softmax（N=128 批量向量化）每元素耗时 `{{v:cpu_fp32_ns}} ns`，同机单线程 `sgemm`（512×512）每次乘加仅 `{{v:gemm_ns}} ns`，即**单个 Softmax 元素的通用软件开销约折合 `{{v:gemm_ratio}}` 次乘加**（而 d_k=64 时单个注意力分数的 QKᵀ 仅需 64 次乘加，约 `{{v:gemm_dk64}} ns`）。虽然 numpy 多遍临时数组开销偏悲观，但足以佐证专用流式定点数据通路在减少多遍访存与替代超越函数上的必要性。

### 1.5 文献核对记录

本项目所有引文均已通过 arXiv API 与 OpenAlex 核对题名、出处与摘要指标（原始检索记录保留于 `logs/citation_check/`）：

| 文献 | 已核对内容（题名 / 出处 / 摘要指标） | 未核对/边界说明 |
|---|---|---|
| I-BERT, arXiv:2101.01321 | 题名、ICML 2021、摘要 2.4–4.0× 加速 | `i-exp` 定点系数取自独立参考模型 |
| Softermax, arXiv:2103.09301 | 题名、DAC 2021、摘要 2.35× 能效 / 0.90× 面积 | — |
| ITA, arXiv:2307.03493 | 题名、ISLPED 2023、摘要 16.9 TOPS/W / 5.93 TOPS/mm²（22 nm） | 含整机注意力矩阵乘 |
| Electronics 2025, doi:10.3390/electronics14122337 | 题名、VU37P、Softmax 7.6×、<1% 精度损失 | 32 PE 面积与 30%@8192 为正文数据，未复测 |
| TEA-S, doi:10.1109/TCSII.2023.3265710 | 题名、90 nm / 0.5 GHz / 3052 µm² | 引言 TPU 20% 面积未复测 |
| ReHIT, doi:10.1109/tvlsi.2025.3566433 | 题名、1.34 GOPS/W / 3.97 GOPS/mm² / 0.78 ULP | 28 nm 浮点口径 |
| APCCAS 2025 / ScienceChina 2024 / Micromachines 2026 / Milakov 2018 / MIVE 2026 / VEXP 2025 | 题名、出处与发表年份一致 | 正文细节不作绝对值直接对比 |

---

## 2 方案选择与 v2 协同升级依据

### 2.1 基线候选路线打分与瓶颈诊断

项目初期在独立定点规格框架下实现了双模式基线（PLA + `i-exp`）及 base-2 单遍 online。对基线全量复核与对抗边界测试后，精准识别出四项可大幅优化的算法—硬件瓶颈：

1. **PLA `h=0.25` 存在合法输入超 `1 LSB` 反例，且 `h=0.125` 下 MAC 硬件完全冗余**：INT8（`S=1/8`）输入差值 `d = x_max − x` 仅为整数 `0..255`，在 `h=0.25` 下奇数差值落在分段中点，凸函数线性插值正偏经长尾累加会使 `N=128 [0,-37×127]` 达 `1.0279 LSB`、`N=236 [0,-57×235]` 达 `1.2867 LSB`；而当步长细化至 `h=0.125` 时段内偏移 `t ≡ 0`，PLA 退化为查表，且 `d ≥ 95` 时 `round(65536·e^(-d/8)) = 0`，因此 `240×32-bit` 系数 ROM 与 `1×DSP48E1` 乘加完全可压缩为一张 **95 项直查 ROM**（0 DSP、2 拍流水）。
2. **LOD 初始种子误差达 50%，导致 4 步 NR 消耗 42 拍**：在 `N=8` 短向量下，倒数阶段占单帧总周期（92 拍）的 **45.7%**。改用按规格化尾数高 6 位索引的 **64×16-bit 无减法右端点种子表**（向下取整至 `256` 倍数，低 8 位恒 `8'hFF`，`({seed_hi, 8'hFF} >> sh) == r0 − 1`），可将初始相对误差由 `1/2` 压至 `1/64`，且彻底消除 24-bit 减法器与额外流水拍，使 NR 从 4 步降至 **2 步（`{{v:s_recip_v2}}` 拍，全局舍入前误差严格 `< 0.486 LSB`）** 或 **1 步（`{{v:s_recip_v2_it1}}` 拍，省 30 拍）**，且右端点向下取整从数学上严格保证 `s·r_0 < 1`，避免无符号减法 `2^24 − sr` 下溢。
3. **base-2 online 改变函数定义，且上游 `1/ln2` 预缩放不成立**：实测证明直接用 base-2 与自然底 Softmax 差值高达 `{{v:on_b2_vs_be}}`；若将 `1/ln2` 折入上游 INT8 量化，因 `±128` 饱和截断会导致高达 **200.11 LSB** 误差（见 5.6）。为此 v2 提出**自然底预分解 `e^(q/8) = 2^k · M`（`1 ≤ M < 2`）**，用单口 `256×26-bit` ROM 在 LOAD 与 OUT 间时分复用，既消除独立 EXP 遍又严格逼近自然底 Softmax。
4. **流式归约 vs 字面归约树**：输入为 8-bit 串行 AXI4-Stream（1 元素/拍），字面实现 `N=256` 二叉归约树需 `{{v:tree_max_lut}} LUT / {{v:tree_max_ff}} FF`（max 树）和 `{{v:tree_sum_lut}} LUT / {{v:tree_sum_ff}} FF`（sum 树，见 `results/whatif_tree.md`），远超本设计整机资源；流式 1 比较器 / 1 累加器不损失吞吐。

### 2.2 关键微架构决策汇总

| 决策项 | 备选方案 | 最终方案与工程依据 |
|---|---|---|
| 指数近似单元 | 6 级 PLA + 1×DSP / 9 级 `i-exp` | **v2 95 项直查 Exp LUT（2 级，0 DSP）**；保留 PLA/`i-exp` 参数化兼容用于设计空间对照 |
| 倒数初值与迭代 | LOD 种子 + 4 步 NR（42 拍） | **v2 64×16b 256 倍数无减法种子表 + 1~2 步 NR（{{v:s_recip_v2_it1}} / {{v:s_recip_v2}} 拍）**，33.49M 全分母 0 下溢，2 步最坏 `3.046e-5`、1 步 `2.521e-4` |
| 单遍 Online 架构 | base-2 替换（偏离自然底） | **v2 自然底 `e^(q/8)=2^k·M`**，单口 `256×26-bit` ROM 复用（`0.5 BRAM`），6-bit 指数差上限 `46`，对自然底 FP64 保持 `≤1 LSB` |
| Transformer 掩码支持 | 上游置 `-128`（有效分数偏低时仍泄漏概率） | **全模式 `EN_MASK=1` 完整数据通路**（`s_axis_tuser` + 9-bit `in_buf` + `any_valid` 全屏蔽行除零保护），覆盖 PLA/`i-exp`/直查 LUT/自然底 Online |
| 共享乘法器 `r` 的 25-bit 处理 | 25×25 无符号乘法（4 DSP） | 存 `rm = r−1`（24 bit），利用 `r·b = rm·b + b` 将 `+b` 与舍入常数 `2^31` 无重叠拼入 DSP C 端口，仅需 **2×DSP48E1** |
| 输出反压与重算 | 全流水线随 `tready` 停顿 / 存 `e_buf` | `credit` 计数 + 32 深输出 FIFO（流水线自由运行）；OUT 遍重算 `e_q` 避免 256×17-bit 存储 |
| Q0.8 行和余数处理 | 最大元素吸收余数强制和为 1 | 默认数据通路不做余数注入：下游 `O=PV` 实测余数注入反而使 `N=256` 相对 L2 误差劣化 3×（见 6.5） |

---

## 3 微架构与 RTL 实现

### 3.1 顶层框图与参数化模块体系

![图 3-1 基线与 v2 协同升级数据通路框图（rtl/softmax_top.v）](figs/fig_arch.png)

RTL 采用可综合 Verilog-2001 编写，共 18 个文件（`rtl/`），通过 `FIX_MODE`、`FIX_H`、`EN_DIRECT_LUT`、`EN_ONLINE`（`0/1/2`）、`USE_SEED_LUT`（`0/1`）、`EN_MASK`（`0/1`）六个综合参数支持从超轻量单模式到全四模式带掩码动态可配的无缝裁剪。三张 v2 查找表（`softmax_exp_lut_rom.v`、`softmax_recip_seed_rom.v`、`softmax_nat_rom.v`）与 PLA 表（`softmax_pla_rom.v`）均由 Python 脚本从参考模型自动生成，并在每次回归前执行 `--check` 强校验。

基线主设计 `full` 实现后分模块资源占用如下（注：Vivado `-flatten_hierarchy rebuilt` 会将 `u_mul` 2×DSP48E1、`u_fifo`、`u_max`、`u_requant` 等紧凑叶模块折叠进顶层 `softmax_top` 汇总，故子行仅显式保留未被折叠的大层级，顶层合计包含全部 3 个 DSP48E1 与全部寄存器）：

{{inc:results/modules.md}}

### 3.2 主 FSM 与各状态周期对比

![图 3-2 主 FSM 状态链与基线/v2 各状态周期实测占比](figs/fig_fsm.png)

两遍模式周期通式：基线 PLA 为 `3N + {{v:cyc_const_pla}}`（`iters=4`），基线 `i-exp` 为 `3N + {{v:cyc_const_iexp}}`，**v2 直查 LUT + 64×16b 种子表** 降至 `3N + {{v:cyc_const_v2d}}`（`iters=2`，`N=8` 帧周期 `{{v:per_v2d_8}}` 拍）或 `3N + {{v:cyc_const_v2d1}}`（`iters=1`，`N=8` 帧周期 **`{{v:per_v2d1_8}}` 拍**）；**v2 自然底单遍 Online + 64×16b 种子表** 跳过独立 EXP 遍，周期通式降至 **`2N + {{v:cyc_const_v2n}}`**（`iters=2`，`N=128` 帧周期 `{{v:per_v2n_128}}` 拍）或 **`2N + {{v:cyc_const_v2n1}}`**（`iters=1`，`N=128` 帧周期 **`{{v:per_v2n1_128}}` 拍**、`N=256` 帧周期 **`{{v:per_v2n1_256}}` 拍**）。

### 3.3 关键新增模块与微架构细节

1. **95 项直查 Exp LUT（`rtl/softmax_exp_lut.v`）**：
   - Stage 1 计算 8-bit 无符号差 `d = x_max − x` 与域外标志 `is_zero = (d >= 95)`，仅对 `~is_zero` 的元素更新地址寄存器 `d1[6:0]` 实现操作数隔离；
   - Stage 2 查 95 项 17-bit ROM 并输出 `e_q = zero1 ? 0 : rom_e`。相比 `sub_clamp + exp_pla`（7 拍 + 1 DSP），总延迟仅 **2 拍**（EXP/OUT 两遍共省 10 拍）、**0 DSP**。
2. **64×16-bit 无减法种子表倒数与同步复位修复（`rtl/softmax_recip.v`）**：
   - 规格化与查表：对 `acc_p = max(acc, 65536)` 通过 9 路优先级译码直接提取 `sh = floor(log2(acc_p)) − 16 ∈ [0,8]` 与小数高 6 位 `idx = (acc_p >> (p−6)) & 63`（无需原 LOD 的 16-bit `lo16` 或树）；
   - **256 倍数 `seed−1` 零减法器编码**：将 64 项右端点向下取整种子再向下取整至 `256 (=2^8)` 的倍数 `seed[idx]`，因 `seed[idx] − 1` 的低 8 位恒为 `8'hFF`，`softmax_recip_seed_rom`（`rom_style="distributed"`）仅存高 16 位 `seed_hi`（总容量 `64×16 = 1,024 bit`，仅约 16 个 LUT6）；又因 `sh ∈ [0,8]` 必整除 `256`，代数恒等式 `({seed_hi, 8'hFF} >> sh) == (seed[idx] >> sh) − 1 == r0 − 1` 对全部 64×9 组合严格成立，在 `R_LOD` 单拍纯移位直接生成 `rm0`（消除 F6 的 24-bit 减法器关键路径并省去额外拍），`iters=1/2` 分别仅需 **`{{v:s_recip_v2_it1}}` / `{{v:s_recip_v2}}` 拍**；
   - P1-1 修复：对 `s_q` 施加 `(* direct_reset = "no" *)` 且对 `guard` 施加 `(* max_fanout = 12 *)`，防止高扇出 `FDRE/R` 同步复位路径违例。
3. **自然底单遍 Online 引擎（`rtl/softmax_online_nat.v`）**：
   - 共享单口 `256×26-bit` ROM（`6-bit signed k ∈ [-24,+22]` + `20-bit M_frac`，因 `M ∈ [1,2)` 隐含 MSB=1 恒成立），LOAD 与 OUT 严格互斥，复用同一地址口（本地寄存 `out_sel_q` 隔离 FSM 扇出，0 额外周期）与同一组同步 ROM 输出寄存器 `(rom_k_q, rom_mf_q)`，使综合工具自动映射为单块 `RAMB18E1`（`0.5 BRAM`），相比分散 LUT-ROM 节省约 90 LUT 与 23 FF 并显著改善时序；
   - LOAD 流水（A/B/B2/C 四级，吞吐 1 元素/拍）：Stage A 查 ROM 并寄存 `(rom_k_q, rom_mf_q)`；Stage B 仅执行 6-bit 指数比较与差值计算 `up / dn ∈ [0,46]`（严禁截断为 5 bit）并预解码清零标志 `ds_zero = first_a | (gt & (up >= 29))`、`dn_zero = (dn >= 21)`（对 `ds_b/dn_b` 加 `direct_reset="no"` 消除 `FDRE/R` 建立惩罚）；Stage B2 独立完成 21-bit 项移位 `t_b2 = dn_zero_b ? 0 : (m_b >> dn_b)`（切断 6-bit 减法到移位链的长路径）；Stage C 以 `keep` 锁定的平衡 3 级 LUT 右移（4:1 → 4:1 → 2:1+清零+XOR 折叠至单个 LUT5 直驱 `CARRY4`）完成 29-bit Q.20 累加 `s20 <= s_sh + {8'd0, t_b2}`，帧末右移 4 位**截断**（`s20[28:4]`，非舍入）送入倒数单元；
   - OUT 流水（0/1/2 三级，吞吐 1 元素/拍）：Stage 0 复用共享 ROM 输出寄存 `(rom_k_q, rom_mf_q[19:4])` 并流水化 1-bit `out_m0`（掩码标志）；Stage 1 计算 `kdiff = k_max − out_k0` 及 `out_zero1 = (kdiff >= 17) | ~out_m0`；Stage 2 输出 17-bit `e_q = out_m16_1 >> out_kdiff1`。
4. **全模式 Attention Mask 数据通路（`EN_MASK=1`）**：
   - `s_axis_tuser`（1=有效、0=屏蔽）与 `s_axis_tdata` 拼接为 9-bit 写入 `in_buf`；`u_max` 与 `u_on` / `u_on_nat` 仅在 `in_valid = in_fire & in_mask` 时更新，首个有效元素以 `~any_valid` 作为 `first`；
   - OUT/EXP 遍中，`x_mask_eff = buf_mask & any_valid` 同步送入 `sub_clamp`、`exp_lut`、`g_on` 与 `online_nat`，保证即使被屏蔽元素的输入大于有效最大值（`x_masked > x_max_valid`）也会被强制置 `e_q = 0`；全屏蔽行（`any_valid = 0`）使 `acc_sel = 0`，显式触发 `u_recip.prot = 1` 并输出全 `0`。

### 3.4 接口时序波形

![图 3-3 RTL 仿真波形（由 VCD 绘制）：上为无反压 PLA h=0.125 帧，下为带随机反压 i-exp 帧](figs/fig_wave.png)

---

## 4 验证

### 4.1 双轨 + 门级验证策略

- **轨 1（逐位功能验证）**：基线模式与未改动的 `model/golden_model.py`（及 `golden_ext.py`）逐位一致；v2 模式与 `model/golden_v2.py` 逐位一致。TB 逐元素比对输出，逐帧校验内部 `acc`、`r`、NR 收敛断言、饱和/tlast 标志与 AXI4-Stream 保持协议；所有输出同时转储文件由 Python 独立二次复核，并生成 SHA-256 哈希清单（`results/regression_hashes.txt`）。
- **轨 2（定点 vs 高精度浮点误差）**：直接基于 **RTL 实际输出**与 `np.float64` 自然底 Softmax 计算 `MAX abs`、`P99`、`mean`、`sum_dev`、严格 `top-1` 及并列感知 `top-1`，并专门纳入全部定向合法对抗反例与 `N=49`（Swin 7×7 窗口）。
- **单元级穷举**：`exp_unit` 覆盖全部 4 档 PLA（16,416 点）、`i-exp`（4,104 点）及 **Direct 95-LUT 全部 256 个差值点 + 6 组掩码置零点**；`recip` 与 `recip_seed` 覆盖全部 **64 段边界 ±2 点**、随机分母、`acc < 65536` 除零保护注入及 20,003 次乘法器自检；另在 Python 中对 `USE_SEED_LUT=1` 完成了 `[65536, 2^25−1]` 全部 `33,488,896` 个分母的 `iters=1/2` 穷举无下溢验证。
- **门级网表仿真**：对 `full`、`full_online`、`v2_direct_seed2`、`v2_direct_mask`、`v2_online_nat`、`v2_online_nat_mask`、`v2_full` **七个核心与掩码变体**的布线后功能网表（`write_verilog -mode funcsim`）跑同一自校验 TB，验证门级功能与 RTL 逐位一致并采集 SAIF 翻转率。

### 4.2 轨 1 回归结果（Vivado xsim {{v:vivado_ver}}）

本次回归（{{v:reg_mode}}）共 `{{v:reg_groups}}` 个顶层组、`{{v:reg_vectors}}` 条向量、`{{v:reg_elems}}` 个输出元素，耗时约 `{{v:reg_minutes}}` 分钟，结论：**{{v:reg_ok}}**。

单元测试：

{{inc:results/regression_summary.md#1.}}

顶层回归：

{{inc:results/regression_summary.md#2.}}

### 4.3 覆盖率

{{inc:results/regression_summary.md#3.}}

说明：4 档 PLA 全部段、`i-exp` 全部 24 档移位量、**v2 Direct 95-LUT 全部 95 项有效差值（`95/95`）** 均 100% 命中；v2 自然底 Online 的 6-bit 重归一移位实测覆盖至理论最大值 **`{{v:cov_online_nat_renorm_max_shift}}`**；Attention Mask 共覆盖 `{{v:cov_mask_events}}` 个屏蔽元素、`{{v:cov_allmask_frames}}` 个全屏蔽行并精确触发 `{{v:cov_prot_events_mask}}` 次全屏蔽除零保护；全部 `{{v:cov_nr_checks}}` 次 NR 收敛断言 0 失败。

### 4.4 轨 2 精度结果（由 RTL 实际输出计算）

{{inc:results/regression_summary.md#5.}}

要点：（1）所有配置下并列感知 `top-1` 均为 `100.00%`；在 `N=256` 近并列对抗输入 `[-1, 0, -1×254]` 下，Q0.8 量化将全行折叠为 `1`，严格 `argmax` 索引偏移但并列感知 `top-1` 仍为 100%（见 6.5）。（2）`h=0.25` 在随机集内表现 1.00 LSB，但在合法对抗向量 `adv_n128_tail37` 与 `adv_n236_tail57` 上实测超标至 `1.0279 / 1.2867 LSB`；升级为 `h=0.125`、`v2 Direct 95-LUT` 及 `v2 自然底 Online` 后全部降至 `0.1179 / 0.2867 LSB`，全域稳定在 `≤ 1.00 LSB`。（3）`P99 ≤ 0.5 LSB` 在 `N=8` 受 Q0.8 自身量化底限制未闭合（`N=64/128/256` 均已 `≤ 0.49 LSB`），如实披露。

### 4.5 布线后门级网表仿真

`full`、`full_online`、`v2_direct_seed2`、`v2_direct_mask`、`v2_online_nat`、`v2_online_nat_mask`、`v2_full` 七个变体的布线后功能网表在 `{{v:gate_loads}}` 组负载共 `{{v:gate_frames}}` 帧背靠背仿真中**{{v:gate_ok}}**，周期数与 RTL 完全一致（明细见 5.3）。

---

## 5 综合、性能、功耗与设计空间对比

### 5.1 综合与实现（Vivado {{v:vivado_ver}}，`{{v:fpga_part}}`，{{v:fpga_family}}）

流程采用非工程模式 OOC 综合 → `opt/place/phys_opt/route`（`scripts/synth.tcl`）。非时钟输入建立时间与全部输出施加周期 20% 外部延迟预算，所有变体均通过 `check_timing` 强门禁（`input_delay_missing == 0`）。需要严格厘清两项 OOC 时序边界：

1. **输出边界路径与片内 `reg-to-reg` 分列**：在部分约束点下（如 `pla_h0p25` 及 `4.0 ns` 下的 `full_p4p0`），最差路径位于输出口（`Logic Levels = 0`，包含真实寄存器 `T_co` 与布线延迟，以及 OOC 模型下发射时钟树插入延迟与捕获参考 0 延迟之差，不能笼统视为虚假开销）。因此脚本在布线后独立提取 `timing_paths_reg2reg.rpt` 与 `timing_paths_in2reg.rpt`，将 OOC 全接口 WNS 与片内 `reg-to-reg` WNS 严格分列。
2. **OOC 输入 Hold 豁免与 Fmax 口径（P0-2）**：F5 对输入施加的 `set_false_path -hold` 仅用于消除 OOC 阶段虚拟发射时钟 0 源延迟造成的假违例，**不能据此宣称板级/系统集成后的输入 Hold 已签核**（集成至共享时钟树后须重签）。此外，因外部 I/O 预算随周期按 20% 同步缩放，本报告**不对任何违例变体用 `1/(T−WNS)` 外推 Fmax**，仅对时序收敛（MET）变体给出实测通过频点及片内 `reg-to-reg` 估算值。

{{inc:results/synth_summary.md}}

关键结论：

- **v2 面积、DSP 与单路线对照权衡**：`v2_direct_seed2` 实现后仅占 **`{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP`**，相对基线 `full`（`{{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP`）LUT 减少 `{{v:v2d_lut_save}}`、FF 减少 `{{v:v2d_ff_save}}`、减少 1 个 DSP48E1，且 5.0 ns 下 `OOC WNS = {{v:wns_v2d}} ns`、片内 `reg-to-reg WNS = {{v:int_wns_v2d}} ns`（片内估算 `{{v:int_fmax_v2d}} MHz`）。即便与仅固化单路线的 `pla_h0p125`（`{{v:lut_h0125}} LUT / {{v:ff_h0125}} FF / {{v:dsp_h0125}} DSP`）横向对照，`v2_direct_seed2` 以 `+{{v:d_lut_v2d_vs_h0125}} LUT`（主要来自 64×16b 种子表/移位器与纯 LUT 指数直查）换取 **−1 个 DSP48E1、−{{v:d_ff_v2d_vs_h0125}} FF、每帧缩短 {{v:v2d_save_cyc_8}}/{{v:v2d_save_cyc_128}} 拍（N=8/128）以及 −{{v:saif_v2d_vs_h0125_save}} 的 SAIF 动态功耗**，综合权衡优势明确。
- **v2 自然底单遍面积紧凑**：`v2_online_nat` 仅占 **`{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM`**（共享单口 `256×26` ROM 复用，`{{v:bram_v2n}} BRAM`，LUT 与 FF 均低于基线 `full` 且少 1 个 DSP），5.0 ns 下 `OOC WNS = {{v:wns_v2n}} ns`、`INT WNS = {{v:int_wns_v2n}} ns` 零违例收敛。
- **250 MHz 与高频非输出端点违例拆分**：基线 `full` 在当前 OOC 约束下已通过的最高实测频点为 **`{{v:fmax_met}} MHz`**（`{{v:fmax_met_period}} ns`，`WNS={{v:fmax_met_wns}} ns`）。在 `4.0 ns`（250 MHz）下，`full_p4p0` 为 `{{v:p4p0_ok}}`（`OOC WNS={{v:p4p0_wns}} ns`、`INT WNS={{v:p4p0_int_wns}} ns`）；`v2_direct_p4p0`（`OOC WNS={{v:wns_v2d4}} ns`、`INT WNS={{v:int_wns_v2d4}} ns`，总/非输出违例 `{{v:fail_v2d4}}/{{v:nonout_fail_v2d4}}`）与 `v2_online_nat_p4p0`（`OOC WNS={{v:wns_v2n4}} ns`、`INT WNS={{v:int_wns_v2n4}} ns`，总/非输出违例 `{{v:fail_v2n4}}/{{v:nonout_fail_v2n4}}`）在 4.0 ns 探索中如实记录违例；进一步收紧至 `3.5 ns` 与 `3.0 ns` 时 `full` 分别为 `{{v:p3p5_ok}}` 与 `{{v:p3p0_ok}}`，可见更高频下片内 `reg-to-reg` 同样存在大量违例端点，不能将高频违例仅归因于输出接口。

![图 5-1 基线分模块资源与基线/v2 全变体整机资源对比（实现后）](figs/fig_resources.png)

### 5.2 周期数与吞吐对比

{{inc:results/regression_summary.md#4.}}

关键提升（200 MHz 实测背靠背帧周期）：
- **短向量（`N=8`）**：基线 PLA 需 `{{v:per_pla_8}}` 拍；`v2_direct_seed2` 降至 **`{{v:per_v2d_8}}` 拍（`iters=2`，−{{v:v2d_save_8}}）** / **`{{v:per_v2d1_8}}` 拍（`iters=1`，−{{v:v2d1_save_8}}）**；`v2_online_nat` 降至 **`{{v:per_v2n_8}}` 拍（`iters=2`，−{{v:v2n_save_8}}）** / **`{{v:per_v2n1_8}}` 拍（`iters=1`，−{{v:v2n1_save_8}}）**；
- **中等与长向量（`N=49/128/256`）**：`v2_online_nat` 在 `iters=2` 下分别仅需 **`{{v:per_v2n_49}}` / `{{v:per_v2n_128}}` / `{{v:per_v2n_256}}` 拍**（`N=128` 达 **`{{v:melem_v2n_128}} Melem/s`**、`N=256` 达 **`{{v:melem_v2n_256}} Melem/s`**）；在 `iters=1` 低延迟档下进一步缩至 **`{{v:per_v2n1_49}}` / `{{v:per_v2n1_128}}` / `{{v:per_v2n1_256}}` 拍**（`N=128` 缩短 `{{v:v2n1_save_128}}`、吞吐 `{{v:v2n1_gain_128}}×` 达 **`{{v:melem_v2n1_128}} Melem/s`**，`N=256` 达 **`{{v:melem_v2n1_256}} Melem/s`**）。

### 5.3 功耗与能效（含全负载 SAIF 标注）

{{inc:results/perf_energy.md}}

说明：（1）器件静态功耗（约 `{{v:p_static}} W`）为整颗 `{{v:fpga_part}}` 芯片静态底噪，并非本小规模模块独立消耗，故全表同时列出总功耗与仅动态功耗双口径；（2）SAIF 标注功耗基于布线后门级网表真实翻转率，所有变体与负载均已补齐 `pJ/op` 与 `GOPS/W`（无空缺）；`v2_direct_seed2` 在 `N=128` 下 SAIF 动态功耗仅 **`{{v:saif_v2d_dyn_128}} W`**（较基线 `pla_n128_h0125` 的 `{{v:saif_h0125_dyn}} W` 进一步下降），`v2_online_nat` 为 **`{{v:saif_v2n_dyn_128}} W`**；（3）全部功耗数字均为 Vivado 工具估算（OOC 不含 I/O 缓冲），非上板实测。

### 5.4 设计空间扫描与 Pareto 分析

{{inc:results/sweep_summary.md#A.}}

![图 5-2 误差—ROM 容量与误差—整机 LUT 的 Pareto 前沿（含 v2 升级点）](figs/fig_pareto.png)

![图 5-3 整数 exp 近似误差（h=0.125 与 v2 Direct 95-LUT 在 INT8 可达点完全重合）](figs/fig_exp_err.png)

{{inc:results/sweep_summary.md#B.}}

![图 5-4 误差与周期数随 NR 迭代次数变化（64×16b 无减法种子表将收敛点由 4 步降至 1~2 步）](figs/fig_iters.png)

RTL 关键点独立复核（共 `{{v:kp_groups}}` 组，与 golden 指标**{{v:kp_ok}}**）：

{{inc:results/sweep_summary.md#D.}}

![图 5-5 N=128 attn 分布下的定点输出误差直方图](figs/fig_err_hist.png)

### 5.5 三级对比：本机 CPU 基线、已发表工作与本设计

本机单线程 CPU 基线实测（B/C 两项已与验收步长 `h=0.125` 对齐，另增 D 项 v2 算法软件对照）：

{{inc:results/cpu_baseline.md}}

{{inc:results/compare.md#1.}}

![图 5-6 N=128 吞吐与每 op 动态能耗对比（CPU vs 基线 vs v2 升级架构）](figs/fig_compare.png)

{{inc:results/compare.md#2.}}

公平性说明：（1）本机 CPU（{{v:cpu_name}}）单核主频高且支持 AVX2，单核批量 FP32 numpy `N=128` 最快 `{{v:cpu_fp32_128}} Melem/s`（中位 `{{v:cpu_fp32_128_med}} Melem/s`）；本设计单通道串行 PE 在 200 MHz 下，**`v2_online_nat` 达 `{{v:melem_v2n_128}} Melem/s`**，相对同算法 CPU 定点复现（`{{v:cpu_fixed_128}} Melem/s`）加速 **`{{v:v2n_vs_fixed}}×`**，相对 golden 整数软件实现（`{{v:cpu_int_128}} Melem/s`）加速 **`{{v:v2n_vs_int}}×`**，相对 v2 直查整数软件实现（`{{v:cpu_v2int_128}} Melem/s`）加速 **`{{v:v2n_vs_v2int}}×`**，与 AVX2 FP32 numpy 比值为 `{{v:v2n_vs_fp32}}×`（如需进一步提升绝对吞吐，可扩展为 2–4 路并行 PE）；（2）CPU 功耗未实测，表中使用标称处理器基础功耗 `{{v:cpu_w}} W` 作量级参考，不夸大为实测能效倍数；（3）已发表工作工艺、位宽、PE 数与功能范围各异，仅作背景参照。

### 5.6 单遍 Online Softmax 专项评估（基线 base-2 vs v2 自然底 `e^(q/8)=2^k·M`）

{{inc:results/online_eval.md}}

### 5.7 Attention Mask 完整数据通路专项验证（`EN_MASK=1`）

在 Transformer 因果解码器与变长序列填充场景中，不能简单以输入 `−128` 替代掩码（有效分数同样偏低时仍会分到非零概率）。本设计通过 `EN_MASK=1` 完整支持 `s_axis_tuser` 逐元素掩码，覆盖 PLA、`i-exp`、Direct 95-LUT 与自然底 Online 四条路线，包含：全有效对照、因果后缀掩码、首/尾屏蔽、单有效元素、`x_masked > x_max_valid` 反压保护以及全屏蔽行显式除零保护（`acc=0 → prot=1 → 输出全 0`）。

- **资源、时序与门级 SAIF 实测（200 MHz，5.0 ns）**：
  - `v2_direct_mask`：**`{{v:lut_v2dm}} LUT / {{v:ff_v2dm}} FF / {{v:dsp_v2dm}} DSP / {{v:bram_v2dm}} BRAM`**（相对 `v2_direct_seed2` 仅增 `{{v:d_lut_v2dm}} LUT / {{v:d_ff_v2dm}} FF`），`OOC WNS={{v:wns_v2dm}} ns` / `INT WNS={{v:int_wns_v2dm}} ns`，因果掩码 `N=128` 门级 SAIF 动态功耗 **`{{v:saif_v2dm_dyn}} W`**（门级仿真 bit-exact PASS）；
  - `v2_online_nat_mask`：**`{{v:lut_v2nm}} LUT / {{v:ff_v2nm}} FF / {{v:dsp_v2nm}} DSP / {{v:bram_v2nm}} BRAM`**（相对 `v2_online_nat` 仅增 `{{v:d_lut_v2nm}} LUT / {{v:d_ff_v2nm}} FF`），`OOC/INT WNS={{v:wns_v2nm}} ns`，因果掩码 `N=128` 门级 SAIF 动态功耗 **`{{v:saif_v2nm_dyn}} W`**（门级仿真 bit-exact PASS）；
  - `v2_full_mask`（四模式 + 掩码）：**`{{v:lut_v2fm}} LUT / {{v:ff_v2fm}} FF / {{v:dsp_v2fm}} DSP / {{v:bram_v2fm}} BRAM`**，`WNS={{v:wns_v2fm}} ns` 收敛。
- **轨 2 掩码精度结果（`v2_mask` 回归组 RTL 实际输出）**：

{{inc:results/regression_summary.md#6.}}

---

## 6 真实失败记录、AI 使用声明、分工与精度边界

### 6.1 真实工具与时序失败记录（课程注 (10)，日志均保留在 `logs/failures/`）

**F1 基线首版时序违例（综合/实现）。** 第 1 版 RTL 功能回归通过后首次 5 ns 实现出现 `WNS = {{v:f1_wns}} ns`、`{{v:f1_ep}}` 个违例端点（`{{v:f1_levels}}` 级逻辑，`{{v:f1_delay}} ns` 数据路径，`{{v:f1_dsp}} DSP`）。通过 `timing_probe.tcl` 定位四处瓶颈后，将 `i-exp` 拆至 9 级、乘法器改 `rm=r−1` 并入 DSP C 端口、去除模块级 `use_dsp` 并行化 `sub_clamp` 与 LOD、对 `rm` 与 PLA ROM 输出寄存施加 `keep` 防止吸收至 DSP 输入，最终收敛至正裕量（证据：`logs/failures/F1_timing_violation_v1/`）。

**F2 Vivado 并行启动文件竞争。** 并发同时启动 3 个 Vivado 进程时触发 `couldn't read file ".../unimacro_verilog.tcl"` 报错；通过 `run_synth.py` 启动错峰 20–25 s + 失败单次重试解决（证据：`logs/failures/F2_vivado_parallel_start/`）。

**F3/F4 xsim 批处理与 SAIF 脚手架排错。** ① Windows `.bat` 将 `=` 拆参导致 `-testplusarg STIM=x` 报错，通过 `common.py` 显式加引号解决；② `$dumpfile(reg变量)` 截断改用字面量；③ SAIF 脚本删去多余无对象 `report_switching_activity` 恢复功耗输出（证据：`logs/failures/F0_*`, `F3_*`, `F4_*`）。

**F5 `remove_from_collection` 导致 29 输入口无约束。** XDC 中使用 `remove_from_collection` 触发 `Designutils 20-1307` 导致整句 `set_input_delay` 被丢弃；修复为显式端口列表 + 综合后遍历 `[all_inputs]` 补施加 + `check_timing` 强制门禁 `input_delay_missing == 0`（证据：`logs/failures/F5_input_delay_xdc/`）。

**F6 v2 架构升级首次布局布线时序违例与精准切分修复（历史分支 Vivado 2025.2 / `{{v:f6_part}}` 存档，本合并版已在 Vivado {{v:vivado_ver}} / `{{v:fpga_part}}` 上全量复验收敛）。**

| 字段 | 内容 |
|---|---|
| 现象 | v2 三个新变体功能回归一次通过后，在 Vivado 2025.2（`{{v:f6_part}}`，5.0 ns）首次布局布线均报片内 `reg-to-reg` 建立违例：`v2_direct_seed2` `WNS={{v:f6d_wns_b}} ns`（`{{v:f6d_ep_b}}` 端点）、`v2_online_nat` `WNS={{v:f6n_wns_b}} ns`（`{{v:f6n_ep_b}}` 端点）、`v2_full` `WNS={{v:f6f_wns_b}} ns`（`{{v:f6f_ep_b}}` 端点） |
| 定位 | 逐一核查布线后 `timing_paths_reg2reg.rpt` 发现全部违例仅来自两条精确路径：① `softmax_recip` 的 `R_LOD` 单拍串联了 32 项种子 ROM + 桶形移位 + 24-bit `−1` 进位链（10 级逻辑，`5.983 ns`，恰好占满 `rm_reg[23:1]` 全部 23 个违例端点）；② `softmax_online_nat` 的 OUT Stage 1 单拍串联了共享 ROM 地址 mux（扇出 95）+ `256×26` LUT-ROM（LUT6+MUXF7+MUXF8）+ 6-bit 减法 + `>=17` 判零直驱 `FDRE/CE`（`Setup_fdre_C_CE = -0.205 ns`，恰好对应余下 21 个端点，`23+21=44` 零遗漏）；LOAD Stage C 29-bit 移位累加路径为 0 违例 |
| 修复 | ① 在 `softmax_recip.v` 中将种子表进一步演进为 **64×16-bit 256 倍数 `seed−1` 分布式 ROM**（`rm0 = {seed_hi, 8'hFF} >> sh_r`），在代数上彻底消除 24-bit 减法器与 `R_SEED` 拍，同时将倒数延迟压至 `iters=2` `{{v:s_recip_v2}}` 拍、`iters=1` `{{v:s_recip_v2_it1}}` 拍；② 在 `softmax_online_nat.v` 中将共享 ROM 的 LOAD Stage A 与 OUT Stage 0 合并为同一组同步输出寄存器（省约 90 LUT 与 23 FF 并取消 `o_zero` 对 `CE` 的门控），本地寄存 `out_sel_q` 隔离 FSM 扇出，将 LOAD Stage B 拆为 B（6-bit 比较/减法，`ds_b/dn_b` 加 `direct_reset="no"`）与 B2（21-bit 项移位），并用 `keep` 锁定 Stage C 的 3 级 LUT 移位结构（同步改进 `softmax_online_acc.v`），全部改动保持 100% bit-exact |
| 复跑验证 | 存档（Vivado 2025.2 / `{{v:f6_part}}`）收敛至 `v2_direct_seed2` `{{v:f6d_wns_a}} ns`、`v2_online_nat` `{{v:f6n_wns_a}} ns`、`v2_full` `{{v:f6f_wns_a}} ns`；本合并版在本地 Vivado {{v:vivado_ver}}（`{{v:fpga_part}}`）全量同批次复验收敛：`v2_direct_seed2` `OOC WNS={{v:wns_v2d}} ns`、`v2_online_nat` `OOC WNS={{v:wns_v2n}} ns`、`v2_full` `OOC WNS={{v:wns_v2f}} ns`（全部 0 违例） |
| 证据 | `logs/failures/F6_v2_timing_closure/`（修复前后存档）及本批 `syn/v2_*/summary.txt`、`timing_paths_reg2reg.rpt` |

### 6.2 AI 使用声明（课程注 (9)）

本项目在小组架构决策与验收标准约束下，分阶段使用 AI 编程助手完成 RTL、测试平台、EDA 自动化脚本、交叉验收与报告整理，全部参与阶段、范围与复核方式如实声明如下：

| 阶段 / 工具 | 使用范围 | 人工与自动化复核方式 | 风险与防范 |
|---|---|---|---|
| 第一至五阶段：基线与第三方验收修订（Devin Claude Fable 5.2 Max → Devin Gemini 4 Hydrogen XHigh → OpenCode Qwen4 Max Preview / Grok 4.7 / Qwen4 Max） | 生成基线 RTL（PLA、`i-exp`、LOD NR、base-2 online）、TB、Vivado 2019.2 流程、F1–F5 修复、`h=0.125` 验收升级、对抗反例与 OOC 分路径组规范 | 与未改动 `golden_model.py` 逐位比对，日志全量留存 | 发现 `h=0.25` 对抗反例与 OOC 边界表述瑕疵并纳入回归与门禁 |
| 分支阶段：v2 协同升级（Antigravity） | 设计并实现 95 项直查 Exp LUT、64×16-bit 256 倍数无减法种子表（1~2 步 NR）、自然底 Online Softmax、全模式 Attention Mask（`EN_MASK=1`）、F6 时序切分与单口 ROM 合并、7 网表全负载 SAIF 与下游 `O=PV` 评估 | 33.49M 全分母穷举验证、独立 `golden_v2.py` 与 xsim 逐位回归 | 分支曾存在回归规模缩水、31/32 端口跨批次混用及不同工具器件（Vivado 2025.2 / `xc7a100t`）问题 |
| 合并验证阶段：独立核查与同批次集成（Devin Gemini 4 Neon XHigh） | 独立核查双工程 RTL/TB/日志/报告，合并原工程严格回归规模、P0-2 口径与脚本门禁 + 分支 v2 协同架构，修复 `build_report.py` 版本动态覆盖与标题层级缺陷，并在本机 Vivado {{v:vivado_ver}}（`{{v:fpga_part}}`）全量同批次重跑 `run_all.py` | 全量 `{{v:reg_vectors}}` 条向量逐位回归（39+/45+ SHA-256 哈希）、全部 20 变体同 32 端口 RTL 同批次布局布线、7 网表全负载 SAIF 与报告自动生成 | 严禁任何数据编造；全部当前报告数字均来自本机同批次 `run_all.py` 实测产物 |

### 6.3 小组成员分工与具体贡献（课程注 (7)）

本小组共 4 人，具体贡献统一维护于 `report/members.json`（提交前填写 4 位成员姓名、11 位学号及真实分工后重跑 `scripts/build_report.py` 生成最终 Word）：

| 序号 | 姓名 | 学号 | 具体贡献（提交前填写） |
|---|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} | {{v:m1_contrib}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} | {{v:m2_contrib}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} | {{v:m3_contrib}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} | {{v:m4_contrib}} |

### 6.4 复现说明

环境：Windows，Python 3（`numpy`、`matplotlib`、`python-docx`），Vivado {{v:vivado_ver}}（可通过 `VIVADO_BIN` 指定路径，通过 `FPGA_PART` 指定目标器件，默认 `{{v:fpga_part}}`）。在 `softmax_proj_combined/` 目录下运行 `.\run_all.bat` 或 `python scripts/run_all.py` 即可按顺序完成全量回归、全 20 变体综合实现、7 网表 22 负载门级 SAIF 功耗、what-if 树、CPU 基线、设计空间扫描、online 评估、边界与 `O=PV` 评估、作图及报告构建。

### 6.5 精度边界、合法对抗反例、下游 `O=PV` 与未完成项

本节汇总合法输入对抗反例、Q0.8 量化固有边界（P99、并列折叠与行和上限 `1.4961`）以及下游注意力 `O = P·V` 误差传播定量结果（由 `scripts/analyze_limitations.py` 自动生成）：

{{inc:results/limitations.md}}

**范围外与未完成项说明**：（1）加分项 RMSNorm 复用（原保留槽位）未实现，因需独立 `rsqrt` 定点规格与误差证明，留作后续扩展；（2）未做上板功耗实测、GPU 基线与 ASIC 后端（本题目 `base×1.4` 不强制 ASIC 物理后端，已完成 FPGA 布局布线与门级网表仿真）；（3）所有功耗数据均为 Vivado 工具估算值，CPU 能耗基于标称 PBP 假设。

## 参考文献

1. R. Kim, D. Lee, et al., “Hardware Accelerator for Approximation-Based Softmax and Layer Normalization in Transformers,” Electronics, 14(12):2337, 2025. doi:10.3390/electronics14122337
2. S. Kim, A. Gholami, Z. Yao, et al., “I-BERT: Integer-only BERT Quantization,” ICML, 2021. arXiv:2101.01321
3. J. R. Stevens, et al., “Softermax: Hardware/Software Co-Design of an Efficient Softmax for Transformers,” DAC, 2021. arXiv:2103.09301
4. Z. Mei, H. Dong, et al., “TEA-S: A Tiny and Efficient Architecture for PLAC-Based Softmax in Transformers,” IEEE TCAS-II, 70(9), 2023. doi:10.1109/TCSII.2023.3265710
5. G. İslamoğlu, et al., “ITA: An Energy-Efficient Attention and Softmax Accelerator for Quantized Transformers,” ISLPED, 2023. arXiv:2307.03493
6. M. Milakov, N. Gimelshein, “Online normalizer calculation for softmax,” arXiv:1805.02867, 2018.
7. “ReHIT: Reconfigurable High-Radix Iterative-Taylor Architecture for Ultraprecise Logarithm/Exponential Functions in FPGA-Based Softmax Accelerators,” IEEE TVLSI, 2025. doi:10.1109/tvlsi.2025.3566433
8. Y. Kang, D. Wang, et al., “Hardware-Oriented Approximations of Softmax and RMSNorm for Efficient Transformer Inference,” Micromachines, 17(1):84, 2026. doi:10.3390/mi17010084
9. W. Li, D. Lyu, et al., “Hardware-oriented algorithms for softmax and layer normalization of large language models,” Science China Information Sciences, 67:200404, 2024. doi:10.1007/s11432-024-4137-4
10. “FPGA Implementation and Analysis on Parallel and Pipeline Approximate Softmax for Transformer,” IEEE APCCAS, 2025. doi:10.1109/apccas67402.2025.11377242
11. K. Chen, Y. Gao, et al., “Approximate Softmax Functions for Energy-Efficient Deep Neural Networks,” IEEE TVLSI, 31(1), 2023. doi:10.1109/TVLSI.2022.3224011
12. K. Alexandridis, et al., “MIVE: A Minimalist Integer Vector Engine for Softmax LayerNorm and RMSNorm Acceleration,” arXiv:2606.17781, 2026.
13. I. Vasyltsov, W. Chang, “Efficient Softmax Approximation for Deep Neural Networks with Attention Mechanism,” arXiv:2111.10770, 2021.
14. A. Leiva-Valverde, et al., “A Quantitative Evaluation of Approximate Softmax Functions for Deep Neural Networks,” arXiv:2501.13379, 2025.
15. R. Wang, G. İslamoğlu, A. Belano, et al., “VEXP: A Low-Cost RISC-V ISA Extension for Accelerated Softmax Computation in Transformers,” arXiv:2504.11227, 2025.
16. 课程项目规格书与独立定点参考模型（`model/golden_model.py`、`model/golden_v2.py`），《先进数字集成电路设计》课程题 13，2026。

## 附录 A 各 N 与分布下的设计空间扫描明细

{{inc:results/sweep_summary.md#C.}}
