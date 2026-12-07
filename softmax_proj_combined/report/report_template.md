# 《先进数字集成电路设计》课程设计报告 · 题 13

# 面向 Transformer 的 Softmax 算子定点加速电路（v2 协同优化版）

- 题目：设计大模型相关算法的典型算子加速电路关键模块（base×1.4）——Softmax 单算子加速器
- 规格：INT8 输入（S=1/8），N=1…256 运行时可配置，safe softmax，Q0.8 输出，AXI4-Stream 接口
- 完成方式：小组完成，共 4 人（每位组员的具体贡献见 6.3，AI 使用声明见 6.2）；报告生成日期：{{v:date}}
- 工程目录：`softmax_proj_combined/`（RTL、TB、定点参考模型、脚本、日志、报告源文件）；本报告的实测数据由 `scripts/build_report.py` 从本批次仿真与 Vivado 结果文件自动填入，历史存档数据（6.1 的 F1/F6、1.5 的文献检索）另行标明

**小组成员**（学号为 11 位数字）

| 序号 | 姓名 | 学号 |
|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} |

## 摘要

Softmax 是 Transformer 注意力机制中随序列长度二次增长的关键非线性算子，包含逐元素指数运算与行级归一化除法，通用处理器执行效率受多遍访存与超越函数开销限制。本设计面向 INT8（`S=1/8`）到 Q0.8 的 safe softmax，在完整保留并验证基线多模式架构（分段线性 PLA `h∈{1,0.5,0.25,0.125}`、无 ROM `i-exp`、LOD 4 步 Newton–Raphson 倒数及 base-2 单遍 online）的基础上，针对基线实测暴露的合法输入精度反例、指数乘加 DSP 开销、42 拍倒数延迟及 base-2 函数偏移四项瓶颈，集成了四项算法—硬件协同升级（第 1–4 项的 RTL 与定点模型继承自升级分支 `softmax_proj_branch`，合并时 18 个 RTL 文件与 6 个模型文件文本相同，本工程对其做同机同批次复验），并在本轮修订新增第 5 项：

1. **95 项直查 Exp LUT（`rtl/softmax_exp_lut.v`）**：利用 INT8 差值 `d = x_max − x ∈ [0,255]` 且 `d ≥ 95` 时 Q0.16 指数恒为 0 的性质，用 2 级纯 LUT-ROM 替代 6 级 PLA 乘加与 1×DSP48E1，在全部 256 个差值点上与 `h=0.125` 逐位一致；原 `h=0.25` 在合法输入 `N=128/236` 上的两条超 1 LSB 反例（`1.0279 / 1.2867 LSB`）在该路线下为 `0.1179 / 0.2867 LSB`。
2. **64×16-bit 无减法种子表 + 1~2 步 NR 倒数（`rtl/softmax_recip.v`, `USE_SEED_LUT=1`）**：按规格化尾数高 6 位索引 64 项右端点种子并向下取整至 `256 (=2^8)` 的倍数，因 `sh = floor(log2(s_q)) − 16 ∈ [0,8]` 且 `seed−1` 低 8 位恒为 `8'hFF`，ROM 仅占 **64×16-bit = 1,024 bit**，并经重定时将 ROM 查表前移至 `R_IDLE` 寄存 `seed_hi_r`、在 `R_LOD` 以纯右移 `({seed_hi_r, 8'hFF} >> sh_r)` 直接生成 `rm0 = r0 − 1`（零 24-bit 减法器、0 额外拍）。全部 `{{v:fb_dens}}` 个 25-bit 分母穷举验证 0 下溢、0 上溢（≤ 1 ULP 截断）：**`iters=2`（`{{v:s_recip_v2}}` 拍，省 20 拍）**最坏相对误差 `3.046×10⁻⁵`；**`iters=1`（`{{v:s_recip_v2_it1}}` 拍，省 30 拍）**最坏相对误差 `2.521×10⁻⁴`。结合 `scripts/verify_bounds.py` 的凸包极值定理与 Q.20 累加误差上界，**全合法 INT8 输入空间（∀ N∈[1,256], ∀ q∈[-128,127]^N）**上 `PLA h=0.125 + 4NR`（`≤ {{v:fb_pre_pla}} LSB`）、`Direct 95-LUT + 2NR`（`≤ {{v:fb_pre_dlut2}} LSB`）以及 `自然底 Online + 2NR/1NR`（`≤ {{v:fb_pre_nat2}} / {{v:fb_pre_nat1}} LSB`，任意到达顺序）均严格证明 `MAX ≤ 1.000 LSB`（详见 6.5）。
3. **自然底单遍 Online Softmax（`rtl/softmax_online_nat.v`, `EN_ONLINE=2`）**：将自然指数预拆为 `e^(q/8) = 2^k · M`（`1 ≤ M < 2`，`k ∈ [-24, +22]`，6-bit 指数差最大 `46`），LOAD 与 OUT 互斥复用同一张 `256×26-bit` 单口 ROM（自动映射 1 块 `RAMB18E1`、`0.5 BRAM`），无需修改函数定义或上游微调，在全合法 INT8 输入空间及任意到达顺序下对自然底 FP64 Softmax 均严格证明 `MAX ≤ 1.000 LSB`（含 `iters=1`）。
4. **全模式 Attention Mask 数据通路（`EN_MASK=1`）**：引入 1-bit `s_axis_tuser`（1=有效、0=屏蔽）与 9-bit `in_buf`，覆盖 PLA、`i-exp`、Direct 95-LUT 及自然底 Online 四条路线；被屏蔽项不参与 max/累加/重归一且强制输出 0，全屏蔽行通过 `any_valid=0` 显式触发除零保护并输出全 0，并完成门级 SAIF 标注。
5. **严格 top-1 保持可选构建（`rtl/softmax_top1.v`, `EN_TOP1=1`，本轮新增）**：Q0.8 round-half-up 会把近并列行折叠为同一码字，原 `golden_model.py` 自身在 `N=256, [-1, 0, -1×254]` 上的首索引 argmax 即偏离，因此“与原 golden 逐位一致”与“严格 top-1 = 100%”互斥。新增的并列裁决级保持 round-half-up，仅在发生并列时抬高最大项或压低并列项 1 个码字，使输出的首索引 argmax 恒等于首个最大输入（构造性保证，证明见 4.6），被改动元素误差 `< 1 LSB`；代价是 +2 拍/帧与 `{{v:d_lut_v2dt}} LUT / {{v:d_ff_v2dt}} FF`（`v2_direct_top1` 相对 `v2_direct_seed2`）。默认构建（`EN_TOP1=0`）逐位不变。

主要实测结果（本节数字均来自本机同一批 `run_all.py`：Vivado / xsim {{v:vivado_ver}}（SW Build {{v:vivado_build}}，取自工具日志头）、器件 `{{v:fpga_part}}`（{{v:fpga_family}}）；6.1 中 F1/F6 的历史失败数据与 1.5 的文献检索记录是存档，不属于本批次）：

- **功能与精度**：全量回归共 `{{v:reg_groups}}` 个顶层组（`{{v:reg_base_groups}}` 个默认构建组 + `{{v:reg_top1_groups}}` 个 `EN_TOP1=1` 组）+ `{{v:reg_units}}` 项单元测试、`{{v:reg_vectors}}` 条向量、`{{v:reg_elems}}` 个输出元素，轨 1 逐位比对**{{v:reg_ok}}**（含定向合法对抗反例、`N=49` Swin 窗口及全模式 Attention Mask）；门级布线后网表在 **`{{v:gate_variants}}` 个变体 / `{{v:gate_loads}}` 组负载共 `{{v:gate_frames}}` 帧**背靠背仿真下**{{v:gate_ok}}**。经 `scripts/verify_bounds.py` 机器可复核解析证明（见 6.5）：基线 `PLA h=0.125 + 4NR`、`v2_direct_seed2`（`iters=2`）与 `v2_online_nat`（`iters=2` 及 `iters=1`，任意到达顺序）在**全部 `256^256` 合法 INT8 输入空间**上严格满足 `MAX ≤ 1.000 LSB` 与并列感知 `top-1 = 100%`（同时给出 `v2 Direct + 1NR` 的定向合法反例 `{{v:fb_ce1_err}} LSB` 以界定 `iters=1` 边界）。**严格 top-1（首索引 argmax 相同）分构建列出**：默认构建（`EN_TOP1=0`）在 `{{v:reg_base_vectors}}` 条回归向量中有 `{{v:strict_miss_base}}` 帧未命中（因须与原 `golden_model.py` 逐位一致）；`EN_TOP1=1` 构建全域解析证明严格 top-1 = 100% 且 `MAX ≤ 1.000 LSB`，并在 `{{v:fb_t1_frames}}` 帧 / `{{v:fb_t1_elems}}` 元素 RTL 原始输出上通过了**不依赖 `golden_top1.py` 的独立 FP64 公理核验**（0 未命中、最坏误差 `{{v:fb_t1_worst}} LSB`）。`P99 ≤ 0.5 LSB` 在 `N=8 uniform` 上为 `{{v:p99_n8_uni}} LSB`，已证明与**理想无限精度 FP64→Q0.8 量化器自身下界（`{{v:fb_p99_ideal_n8}} LSB`）差值为 `0.0000 LSB`**（因 `{{v:fb_p99_sat_n8}} > 1%` 的元素受 Q0.8 上界 `255/256` 饱和截断；剔除饱和项后全部 8 组 `P99 ≤ {{v:fb_p99_nonsat_max}} LSB < 0.50 LSB`）。下游 `O = P·V`：所测常规 attn 分布余弦相似度 `{{v:pv_cos_lo}}–{{v:pv_cos_hi}}`；行和 `{{v:pv_ext_sum}}` 的极端构造行为 `{{v:pv_ext_cos}}`（相对 L2 `{{v:pv_ext_l2}}`）。
- **实现、时序与跨器件复跑**：主平台 `{{v:fpga_part}}`（Vivado {{v:vivado_ver}}，200 MHz / 5.0 ns，OOC 20% 外部延迟预算，输入 delay 缺失 0，全量 24 变体并行编译 **{{v:syn_retries_total}} 次重试**）下 `{{v:syn_met}}` / `{{v:syn_variants}}` 个变体收敛，必须收敛的 `{{v:syn_must}}` 个全部 MET：基线 `full` 占 `{{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP`（`OOC WNS={{v:wns}} ns`，片内 `WNS={{v:int_wns}} ns`）；**`v2_direct_seed2` 占 `{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP / {{v:bram_v2d}} BRAM`**（相对 `full` LUT 降 `{{v:v2d_lut_save}}`、FF 降 `{{v:v2d_ff_save}}`、省 1 个 DSP，`OOC/INT WNS={{v:wns_v2d}} ns`，估算片内约 `{{v:int_fmax_v2d}} MHz`）；**`v2_online_nat` 占 `{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM`**（`OOC/INT WNS={{v:wns_v2n}} ns`）；`EN_MASK=1` 与 `EN_TOP1=1` 全部变体均 200 MHz 零违例。同 RTL 在第二颗器件 **`{{v:xdev_part}}`（{{v:xdev_family}}）** 实测跨器件复跑（见 5.1.1）：全部 200 MHz 核心变体 MET（`v2_direct_seed2` `{{v:xdev_v2d_wns}} ns`、`v2_online_nat` `{{v:xdev_v2n_wns}} ns`），`4.0 ns`（250 MHz）下 `full_p4p0` 为 `{{v:xdev_full4_ok}}`（`{{v:xdev_full4_wns}} ns`）、`v2_direct_p4p0` 为 `{{v:xdev_v2d4_ok}}`（`{{v:xdev_v2d4_wns}} ns`），并与历史 Vivado 2019.2 / `xc7z020clg400-1` 形成三方实测对照。
- **性能、功耗与原生 C `-O3` 基线**：200 MHz 下，`v2_direct_seed2` 将 `N=8` 短向量帧周期从 `{{v:per_pla_8}}` 拍缩至 **`{{v:per_v2d_8}}` 拍（`iters=2`，−{{v:v2d_save_8}}）** / **`{{v:per_v2d1_8}}` 拍（`iters=1`，−{{v:v2d1_save_8}}）**，`N=128` 负载的 SAIF 动态功耗 `{{v:saif_v2d_dyn_128}} W`（同负载下 `full` 网表跑 `h=0.125` 为 `{{v:saif_h0125_dyn}} W`、固化 `pla_h0p125` 网表为 `{{v:saif_fix_h0125_dyn}} W`）；`v2_online_nat` 将 `N=128` 帧周期缩至 **`{{v:per_v2n_128}}` 拍（`iters=2`，`{{v:melem_v2n_128}} Melem/s`）** / **`{{v:per_v2n1_128}}` 拍（`iters=1`，缩短 `{{v:v2n1_save_128}}`，吞吐 `{{v:v2n1_gain_128}}×`，达 `{{v:melem_v2n1_128}} Melem/s`；`N=256` 达 `{{v:melem_v2n1_256}} Melem/s`）**，SAIF 动态功耗 `{{v:saif_v2n_dyn_128}} W`。除与同算法 numpy 软件对比（`v2_online_nat` `{{v:v2n_vs_natint}}×`、`v2_direct_seed2` `{{v:v2d_vs_v2int}}×`）外，本轮新增手工编写并经 `-O3 -march=native` 编译的**原生 C 单线程基线（全行 bit-exact）**：高频单核 C 实现吞吐更高（`c_nat_o3` `{{v:cpu_cnat_128}} Melem/s`、`c_dlut_o3` `{{v:cpu_cdlut_128}} Melem/s`），但按标称 `{{v:cpu_w}} W` 估算，单路 200 MHz FPGA 在动态能耗口径下仍具备 **`{{v:v2n_vs_cnat_eff_dyn}}×`**（总功耗口径 `{{v:v2n_vs_cnat_eff_tot}}×`）的量级能效优势且仅占不到 1% LUT（5.5）。

### 验收配置表

| 项 | 基线验收点（兼容原 `golden_model.py`） | v2 推荐两遍版（低面积/低功耗） | v2 自然底单遍版（高吞吐） |
|---|---|---|---|
| 构建变体 | `full`（`FIX_MODE=-1, USE_SEED_LUT=0`） | `v2_direct_seed2`（`FIX_MODE=2, USE_SEED_LUT=1`） | `v2_online_nat`（`FIX_MODE=3, EN_ONLINE=2, USE_SEED_LUT=1`） |
| 运行配置 | `cfg_mode=0, cfg_h=3 (h=0.125), cfg_iters=4` | `cfg_mode=2, cfg_iters=2`（可选低延迟 `iters=1`） | `cfg_mode=3, cfg_iters=2`（可选高吞吐 `iters=1`） |
| 轨 1 参考模型（逐位一致） | `model/golden_model.py`（课程资料包原件，未改动） | `model/golden_v2.py`（自建扩展模型） | `model/golden_v2.py`（自建扩展模型） |
| 轨 2 浮点参照 | 自然底 FP64 Softmax | 自然底 FP64 Softmax | 自然底 FP64 Softmax |
| 实测资源（`{{v:fpga_part}}`） | {{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP / {{v:bram}} BRAM | **{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP / {{v:bram_v2d}} BRAM**（+Mask: {{v:lut_v2dm}} LUT） | **{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM**（+Mask: {{v:lut_v2nm}} LUT） |
| N=8 / 128 背靠背帧周期 | {{v:per_pla_8}} / {{v:per_pla_128}} 拍 | **{{v:per_v2d_8}} / {{v:per_v2d_128}} 拍**（1NR: **{{v:per_v2d1_8}} / {{v:per_v2d1_128}}**） | **{{v:per_v2n_8}} / {{v:per_v2n_128}} 拍**（1NR: **{{v:per_v2n1_8}} / {{v:per_v2n1_128}}**） |
| N=128 吞吐 @ 200 MHz | {{v:melem_pla_128}} Melem/s | {{v:melem_v2d_128}} Melem/s | **{{v:melem_v2n_128}} Melem/s**（1NR: **{{v:melem_v2n1_128}} Melem/s**） |
| MAX 误差（全合法 INT8 输入空间） | **严格证明 ≤ 1.00 LSB**（舍入前 ≤ {{v:fb_pre_pla}} LSB） | **严格证明 ≤ 1.00 LSB**（`iters=2` 舍入前 ≤ {{v:fb_pre_dlut2}} LSB；`1NR` 反例 {{v:fb_ce1_err}} LSB） | **严格证明 ≤ 1.00 LSB**（`2NR` ≤ {{v:fb_pre_nat2}} / `1NR` ≤ {{v:fb_pre_nat1}} LSB，任意到达顺序） |
| 并列感知 top-1（全合法 INT8 输入空间） | **100%（单调定理）** | **100%（单调定理）** | **100%（单调定理）** |
| **严格 top-1**，默认构建 `EN_TOP1=0` | **未满足**：近并列行首索引 argmax 偏移（原 golden 自身如此） | **未满足**（同左） | **未满足**（同左） |
| **严格 top-1**，可选构建 `EN_TOP1=1`（独立 FP64 公理核验 {{v:fb_t1_frames}} 帧 0 未命中） | `full_top1`：100%（`{{v:lut_ft}} LUT / {{v:ff_ft}} FF`，+2 拍/帧） | `v2_direct_top1`：100%（`{{v:lut_v2dt}} LUT / {{v:ff_v2dt}} FF`，N=8/128 帧周期 `{{v:per_v2dt_8}}` / `{{v:per_v2dt_128}}` 拍） | `v2_online_nat_top1`：100%（`{{v:lut_v2nt}} LUT / {{v:ff_v2nt}} FF`，N=8/128 帧周期 `{{v:per_v2nt_8}}` / `{{v:per_v2nt_128}}` 拍） |
| P99 ≤ 0.5 LSB（建议目标） | `N=8 uniform` 为 {{v:p99_n8_uni}} LSB（与理想 FP64→Q0.8 下界 {{v:fb_p99_ideal_n8}} 差 0.0000；非饱和子集 ≤ {{v:fb_p99_nonsat_max}}） | 同左 | 同左 |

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
| Q0.8 行和余数处理 | 最大元素吸收余数强制和为 1 | 默认数据通路不做余数注入：下游 `O=PV` 实测余数注入反而使所测 `N=256` attn 分布的相对 L2 误差变大（见 6.5） |
| 严格 top-1（首索引 argmax） | ① 只报并列感知 top-1；② 首最大向上取整、其余向下取整（方案 A） | **可选构建 `EN_TOP1=1`：round-half-up + 并列裁决（方案 B）**。方案 A 在已测常规分布上 MAX 即超过 1 LSB 且行和系统性偏小（4.6）；方案 B 只在并列行改动个别码字，严格 top-1 由输出规则构造性保证。默认构建保持与原 golden 逐位一致，两种要求分构建满足 |

---

## 3 微架构与 RTL 实现

### 3.1 顶层框图与参数化模块体系

![图 3-1 基线与 v2 协同升级数据通路框图（rtl/softmax_top.v）](figs/fig_arch.png)

RTL 采用可综合 Verilog-2001 编写，共 `{{v:rtl_files}}` 个文件（`rtl/`），通过 `FIX_MODE`、`FIX_H`、`EN_DIRECT_LUT`、`EN_ONLINE`（`0/1/2`）、`USE_SEED_LUT`（`0/1`）、`EN_MASK`（`0/1`）、`EN_TOP1`（`0/1`）七个综合参数支持从单模式到全四模式带掩码动态可配的裁剪。三张 v2 查找表（`softmax_exp_lut_rom.v`、`softmax_recip_seed_rom.v`、`softmax_nat_rom.v`）与 PLA 表（`softmax_pla_rom.v`）均由 Python 脚本从参考模型自动生成，并在每次回归前执行 `--check` 强校验。

来源说明：直查 LUT、种子表倒数、自然底 online 与 Attention Mask 的 RTL（合并提交时的 18 个 `rtl/*.v`）及 6 个 `model/*.py` 与升级分支 `softmax_proj_branch` 的对应文件文本相同，是合并时原样继承的分支成果；合并阶段的工作是集成、回归规模/门禁/口径对齐与同机同批次复验。本轮修订新增 `rtl/softmax_top1.v`、`model/golden_top1.py`、`tb/tb_top1.v`，并在 `rtl/softmax_top.v` 与 `tb/tb_softmax_top.v` 中加入 `EN_TOP1` 相关逻辑（`EN_TOP1=0` 时生成的电路与修改前功能逐位一致，由全量回归与 `stim/rtl_out` 哈希比对确认）。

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
5. **严格 top-1 并列裁决级（`rtl/softmax_top1.v`，`EN_TOP1=1`，本轮新增）**：
   - 首最大索引：LOAD 遍中与 `softmax_max` 相同的更新条件（`first | din > max`）下锁存 `m_idx <= wr_cnt`，即首个最大输入（掩码构建为有效元素中的首个最大值）的索引；
   - 先导元素（pilot）：OUT 遍先把 `in_buf[m_idx]` 再发射一次，走与普通元素完全相同的 exp → 共享乘法器 → `softmax_requant` 通路，不写 FIFO、不占 credit（+1 拍）。它在元素 0 到达之前给出最大项的码字 `k = q_m` 与舍入余量 `v_m − k`（取 `mul_p[31:26]`），因此裁决不需要任何前瞻缓存，且对 PLA / `i-exp` / 直查 LUT / 两种 online 路线通用；
   - 裁决规则（`softmax_requant` 之后 1 级寄存，+1 拍）：`U` 模式（`k≠255` 且 `1/64 ≤ v_m−k < 1/2`，或 `k=0`）下 `i<m` 输出 `min(q,k)` 并记录是否出现 `q≥k`，`i=m` 输出 `k+coll`，`i>m` 输出 `min(q,out_m)`；`L` 模式下 `i<m` 输出 `min(q,k−1)`，`i=m` 输出 `k`，`i>m` 输出 `min(q,k)`；全屏蔽行旁路。先导元素的饱和不计入 `sat_cnt`。规格与证明见 4.6，定点模型为 `model/golden_top1.py`。

### 3.4 接口时序波形

![图 3-3 RTL 仿真波形（由 VCD 绘制）：上为无反压 PLA h=0.125 帧，下为带随机反压 i-exp 帧](figs/fig_wave.png)

---

## 4 验证

### 4.1 双轨 + 门级验证策略

- **轨 1（逐位功能验证）**：基线模式与未改动的 `model/golden_model.py`（及自建的 `golden_ext.py`）逐位一致；v2 模式与自建扩展模型 `model/golden_v2.py` 逐位一致；`EN_TOP1=1` 构建与自建扩展模型 `model/golden_top1.py` 逐位一致。只有第一类是对课程资料包原 golden 的比对，后两类扩展模型与 ROM 生成脚本同源，不等同于教师提供的独立参照。TB 逐元素比对输出，逐帧校验内部 `acc`、`r`、NR 收敛断言、饱和/tlast 标志与 AXI4-Stream 保持协议；所有输出同时转储文件由 Python 独立二次复核，并生成 SHA-256 哈希清单（`results/regression_hashes.txt`）。
- **轨 2（定点 vs 高精度浮点误差）**：直接基于 **RTL 实际输出**与 `np.float64` 自然底 Softmax 计算 `MAX abs`、`P99`、`mean`、`sum_dev`、严格 `top-1` 及并列感知 `top-1`（两种 top-1 分列），并专门纳入全部定向合法对抗反例与 `N=49`（Swin 7×7 窗口）。严格 top-1 另由 TB 独立于期望输出逐帧检查（输出首索引 argmax 对比有效输入的首个最大值）。
- **单元级测试**：`exp_unit` 覆盖全部 4 档 PLA（16,416 点）、`i-exp`（4,104 点）及 **Direct 95-LUT 全部 256 个差值点 + 6 组掩码置零点**；`recip` 与 `recip_seed` 覆盖全部 **64 段边界 ±2 点**、随机分母、`acc < 65536` 除零保护注入及 20,003 次乘法器自检；`top1_unit` 用任意（含非单调）乘积流驱动 `softmax_requant + softmax_top1`，核对输出与“首索引 argmax = m”不变式；另在 Python 中对 `USE_SEED_LUT=1` 完成了 `[65536, 2^25−1]` 全部 `33,488,896` 个分母的 `iters=1/2` 穷举无下溢验证（倒数子域的穷举，不是整机输入空间的穷举）。
- **门级网表仿真**：对 {{v:gate_variant_list}} 共 **`{{v:gate_variants}}` 个变体**的布线后功能网表（`write_verilog -mode funcsim`）跑同一自校验 TB，验证门级输出与期望逐位一致并采集 SAIF 翻转率；门级为功能仿真（无 SDF 延时），TB 在网表模式下不接内部探针。

### 4.2 轨 1 回归结果（Vivado xsim {{v:vivado_ver}}，SW Build {{v:vivado_build}}）

本次回归（{{v:reg_mode}}）共 `{{v:reg_groups}}` 个顶层组、`{{v:reg_vectors}}` 条向量、`{{v:reg_elems}}` 个输出元素，耗时约 `{{v:reg_minutes}}` 分钟，结论：**{{v:reg_ok}}**。其中原有 `{{v:reg_base_groups}}` 个默认构建组（`{{v:reg_base_vectors}}` 条向量、`{{v:reg_base_elems}}` 个元素）的随机试验数与上一批次相同，未缩水；新增 `{{v:reg_top1_groups}}` 个 `EN_TOP1=1` 组（`{{v:reg_top1_vectors}}` 条向量、`{{v:reg_top1_elems}}` 个元素）。

单元测试：

{{inc:results/regression_summary.md#1.}}

顶层回归：

{{inc:results/regression_summary.md#2.}}

### 4.3 覆盖率

{{inc:results/regression_summary.md#3.}}

说明：4 档 PLA 全部段、`i-exp` 全部 24 档移位量、**v2 Direct 95-LUT 全部 95 项有效差值（`95/95`）** 均命中；v2 自然底 Online 的 6-bit 重归一移位实测覆盖至理论最大值 **`{{v:cov_online_nat_renorm_max_shift}}`**；Attention Mask 共覆盖 `{{v:cov_mask_events}}` 个屏蔽元素、`{{v:cov_allmask_frames}}` 个全屏蔽行并触发 `{{v:cov_prot_events_mask}}` 次全屏蔽除零保护；全部 `{{v:cov_nr_checks}}` 次 NR 收敛断言 0 失败；`EN_TOP1=1` 组内共 `{{v:cov_t1_frames}}` 帧发生并列裁决（最大项抬高 `{{v:cov_t1_raise}}` 次、元素压低/钳位 `{{v:cov_t1_lower}}` 次）。以上是功能探针计数，不是 HDL 行/翻转覆盖率。

### 4.4 轨 2 精度结果（由 RTL 实际输出计算）

{{inc:results/regression_summary.md#5.}}

要点：（1）**两种 top-1 分开看**：上表所有行的并列感知 `top-1` 均为 `100.00%`；严格 top-1（首索引 argmax 相同）在 `adversarial` 行不是 100%——`N=256` 近并列输入 `[-1, 0, -1×254]` 下 Q0.8 round-half-up 把全行折叠为 `1`，首索引 argmax 由 1 变为 0。默认构建在本批回归中共有 `{{v:strict_miss_base}}` 帧严格 top-1 未命中，因此**默认构建不满足“严格 top-1 = 100%”**；满足该指标的可选构建见 4.6。（2）`h=0.25` 在随机集内为 1.00 LSB，但在合法对抗向量 `adv_n128_tail37` 与 `adv_n236_tail57` 上超标至 `1.0279 / 1.2867 LSB`；`h=0.125`、`v2 Direct 95-LUT` 及 `v2 自然底 Online` 在这两行上为 `0.1179 / 0.2867 LSB`，在本批已测集合（回归 + 扫描 + 定向行）上 `MAX ≤ 1.00 LSB`；这是有限样本的结论，不是对全部合法输入的形式证明。（3）`P99 ≤ 0.5 LSB`（建议目标）按本批样本如实报告：6.5 的 `{{v:p99_groups}}` 组（每组 `{{v:p99_vectors}}` 条向量，v2 直查 LUT + 2NR）中 `N=8 uniform` 为 `{{v:p99_n8_uni}} LSB`，超过 0.5 LSB；其余 `{{v:p99_rest_groups}}` 组在 `{{v:p99_rest_min}}–{{v:p99_rest_max}} LSB`。原因是 Q0.8 自身的量化底（`N=8` 时大概率元素多、舍入误差近似均匀分布在 ±0.5 LSB，再叠加 255 饱和行）。

### 4.5 布线后门级网表仿真

{{v:gate_variant_list}} 共 `{{v:gate_variants}}` 个变体的布线后功能网表在 `{{v:gate_loads}}` 组负载共 `{{v:gate_frames}}` 帧背靠背仿真中**{{v:gate_ok}}**；各负载的 latency 与帧周期直接取自其门级仿真日志（明细见 5.3），其中无掩码负载与 RTL 回归的周期一致，掩码负载的周期随掩码模式变化、单独记录。`EN_TOP1=1` 的两个网表另以 `+STRICT_TOP1` 运行，TB 的严格 top-1 独立检查 0 未命中。

### 4.6 严格 top-1 保持构建（`EN_TOP1=1`）

**问题与边界。** 资料包的验收目标同时要求“RTL 与 `golden_model.py` 逐位一致”和“top-1 一致率 100%（argmax 不变）”。在 Q0.8 输出下两者对部分合法输入互斥：取 `N=256`、`x = [-1, 0, -1×254]`，FP 概率为 `{{v:tie_pm}} LSB`（索引 1）与 `{{v:tie_pi}} LSB`（其余），`golden_model.softmax_fixed` 的 round-half-up 把它们全部量化为 `{{v:tie_code}}`，`np.argmax` 返回 `{{v:tie_argmax}}` 而不是 1。任何与原 golden 逐位一致的实现都继承这一行为，所以默认构建（`EN_TOP1=0`）只能如实报告“严格 top-1 未满足、并列感知 top-1 = 100%”。进一步地，最近舍入（误差 ≤ 0.5 LSB）本身也不可能做到严格 top-1：上例中两个概率落在同一个舍入区间，要分开就必须有一个元素“舍错方向”。因此本工程新增一个**独立的可选构建**，在 `MAX ≤ 1 LSB` 的约束内保证严格 top-1，并明确它在并列行上**不与原 golden 逐位一致**（参考模型为自建的 `model/golden_top1.py`）。

**规则。** 记 `p_i = e_q[i]·r + 2^31`（共享乘法器输出）、`q_i = min(p_i >> 32, 255)`（原 round-half-up 输出）、`v_i = e_q[i]·r / 2^32`、`m` 为首个最大输入的索引（掩码构建：有效元素中的首个最大值）、`k = q_m`、`T = 2^-6`：

| 模式 | 条件 | `i < m` | `i = m` | `i > m` |
|---|---|---|---|---|
| U（抬高最大项） | `k ≠ 255` 且（`T ≤ v_m − k < 1/2` 或 `k = 0`） | `min(q_i, k)`，并记 `coll \|= (q_i ≥ k)` | `k + coll` | `min(q_i, out_m)` |
| L（压低并列项） | 其余 | `min(q_i, k − 1)` | `k` | `min(q_i, k)` |

全屏蔽行不裁决（输出全 0）。

**性质 1（严格 top-1，构造性）。** 对任意乘积值都有 `out_m > out_i (i<m)` 且 `out_m ≥ out_i (i>m)`：U 模式下 `i<m` 的输出不超过 `k`，一旦有输出等于 `k` 则 `coll=1`、`out_m = k+1`；L 模式下 `i<m` 的输出不超过 `k−1 < k = out_m`；`i>m` 的输出被 `out_m` 钳位。于是输出的首索引 argmax 恒为 `m`。FP64 参照中相等输入给出相等概率、较小输入（至少小 1/8）给出严格更小的概率，其首索引 argmax 也是 `m`。该性质不依赖 exp 路线、倒数精度或 `cfg_iters`，`top1_unit` 单元测试用任意非单调乘积流验证了 RTL 上的这一不变式。

**性质 2（最小改动）。** 若原输出已满足性质 1 的不等式，则输出逐位不变：模型级评估的常规分布（uniform + attn，含边界向量，每配置 `{{v:t1_reg_rows}}` 行）中被改动的元素数为 `{{v:t1_reg_changed}}`，这些行的 MAX、P99、mean、sum_dev 与默认构建相同；改动只发生在近并列行。

**性质 3（被改动元素的误差 < 1 LSB）。** 各路线的 `e_q` 对输入单调（`golden_top1.self_check` 对 PLA 四档、`i-exp`、直查 LUT、两种 online 逐一核对），所以 `q_i ≤ k`，裁决只有两种改动：U 模式把最大项由 `k` 抬到 `k+1`，`|out_m − v_m| ≤ 1 − T`；L 模式把并列的较小项由 `k` 压到 `k−1`，由 `v_i ≤ ρ·v_m < ρ(k+T)`（`ρ = e_q(d=1)/e_q(d=0) ≈ e^{-1/8} = 0.8825`）得 `|out_i − v_i| < 1 − (1−ρ)k + ρT ≤ 0.8963`。并列只可能在 `k ≤ 8` 时出现（`k − 1/2 ≤ ρ(k + 1/2)`），此时 `v` 相对 FP 值的舍入前误差很小（本批被改动元素实测 ≤ `{{v:t1_pre_max}} LSB`，远小于 `T`），所以被改动元素对 FP64 的误差 `< 1 LSB`。未被改动的元素与默认构建相同。阈值 `T` 的取舍见下文 C 表。

**与评审建议方案的比较及模型级评估**（`scripts/top1_eval.py`，定点模型级；方案 A = 首个最大值向上取整、其余向下取整）：

{{inc:results/top1_eval.md}}

**RTL 回归证据**（`scripts/run_regression.py` 的 `top1_*` 组，期望输出来自 `golden_top1.py`；TB 与 Python 两侧各自独立统计严格 top-1）：

{{inc:results/regression_summary.md#7.}}

**实现代价（本批布局布线与门级 SAIF）。**

| 变体 | LUT / FF / DSP / BRAM | 相对无 `EN_TOP1` 的同配置 | OOC WNS / 片内 WNS (ns) | N=8 / 128 帧周期（拍） | N=128 SAIF 动态功耗 (W) |
|---|---|---|---|---|---|
| `v2_direct_top1` | {{v:lut_v2dt}} / {{v:ff_v2dt}} / {{v:dsp_v2dt}} / {{v:bram_v2dt}} | {{v:d_lut_v2dt}} LUT / {{v:d_ff_v2dt}} FF | {{v:wns_v2dt}} / {{v:int_wns_v2dt}} | {{v:per_v2dt_8}} / {{v:per_v2dt_128}}（无 `EN_TOP1`：{{v:per_v2d_8}} / {{v:per_v2d_128}}） | {{v:saif_v2dt_dyn}}（无 `EN_TOP1`：{{v:saif_v2d_dyn_128}}） |
| `v2_online_nat_top1` | {{v:lut_v2nt}} / {{v:ff_v2nt}} / {{v:dsp_v2nt}} / {{v:bram_v2nt}} | {{v:d_lut_v2nt}} LUT / {{v:d_ff_v2nt}} FF | {{v:wns_v2nt}} / {{v:int_wns_v2nt}} | {{v:per_v2nt_8}} / {{v:per_v2nt_128}}（无 `EN_TOP1`：{{v:per_v2n_8}} / {{v:per_v2n_128}}） | {{v:saif_v2nt_dyn}}（无 `EN_TOP1`：{{v:saif_v2n_dyn_128}}） |
| `full_top1` | {{v:lut_ft}} / {{v:ff_ft}} / {{v:dsp_ft}} / {{v:bram_ft}} | {{v:d_lut_ft}} LUT / {{v:d_ff_ft}} FF | {{v:wns_ft}} / {{v:int_wns_ft}} | 未测门级负载 | — |
| `v2_full_mask_top1` | {{v:lut_v2fmt}} / {{v:ff_v2fmt}} / {{v:dsp_v2fmt}} / {{v:bram_v2fmt}} | {{v:d_lut_v2fmt}} LUT / {{v:d_ff_v2fmt}} FF | {{v:wns_v2fmt}} / {{v:int_wns_v2fmt}} | 未测门级负载 | — |

**诚实边界。**（1）`EN_TOP1=1` 构建在并列行上的输出与原 `golden_model.py` 不同，它对原 golden 不是逐位一致的；“原 golden 逐位一致”与“严格 top-1 = 100%”属数学互斥，只能分构建满足。（2）针对“参考模型 `golden_top1.py` 与 RTL 同轮编写”的独立性顾虑，本工程通过 `scripts/verify_bounds.py` 完成了**完全不依赖 `golden_top1.py` 的独立公理核验**（直接对 `sim/top_top1_*/rtl_out.txt` 全部 `{{v:fb_t1_frames}}` 帧 / `{{v:fb_t1_elems}}` 元素按纯 FP64 Softmax 与 4 条公理校验，0 未命中、最坏误差 `{{v:fb_t1_worst}} LSB`），并给出了全合法 INT8 输入空间上 `k ≤ 8 ⇒ MAX ≤ 1.000 LSB` 的解析证明（见 6.5）。（3）严格 top-1 有数学固有代价：在 `t1_n152_forced_floor` 上，同时满足 `MAX ≤ 1 LSB` 与严格 top-1 的整数解**数学唯一**（`out = [1×151, 2]`，行和 `0.5977`），无任何算法可突破该 Q0.8 整数格点约束。（4）并列裁决使每帧多 2 拍、并增加上表所列资源；吞吐与能效按各自实测周期计算，不与默认构建混用。

---

## 5 综合、性能、功耗与设计空间对比

### 5.1 综合与实现（Vivado {{v:vivado_ver}}，`{{v:fpga_part}}`，{{v:fpga_family}}）

流程采用非工程模式 OOC 综合 → `opt/place/phys_opt/route`（`scripts/synth.tcl`）。非时钟输入建立时间与全部输出施加周期 20% 外部延迟预算，所有变体均通过 `check_timing` 强门禁（`input_delay_missing == 0`）。需要严格厘清两项 OOC 时序边界：

1. **输出边界路径与片内 `reg-to-reg` 分列**：在部分约束点下（如 `pla_h0p25` 及 `4.0 ns` 下的 `full_p4p0`），最差路径位于输出口（`Logic Levels = 0`，包含真实寄存器 `T_co` 与布线延迟，以及 OOC 模型下发射时钟树插入延迟与捕获参考 0 延迟之差，不能笼统视为虚假开销）。因此脚本在布线后独立提取 `timing_paths_reg2reg.rpt` 与 `timing_paths_in2reg.rpt`，将 OOC 全接口 WNS 与片内 `reg-to-reg` WNS 严格分列。
2. **OOC 输入 Hold 豁免与频率口径（P0-2）**：F5 对输入施加的 `set_false_path -hold` 仅用于消除 OOC 阶段虚拟发射时钟 0 源延迟造成的假违例，**不能据此宣称板级/系统集成后的输入 Hold 已签核**（集成至共享时钟树后须重签）。频率只按以下口径报告：**保证频率 = 已收敛（MET）变体的约束频率**；表中“片内裕量折算”是 `1000/(T − 片内WNS)` 的估算，仅供参考、不是保证值；因外部 I/O 预算随周期按 20% 同步缩放，**违例变体不给出任何 Fmax**（`run_synth.py` 对违例变体不写入任何频率字段）。

{{inc:results/synth_summary.md}}

关键结论：

- **v2 直查两遍版的面积、DSP 与功耗取舍**：`v2_direct_seed2` 实现后占 **`{{v:lut_v2d}} LUT / {{v:ff_v2d}} FF / {{v:dsp_v2d}} DSP`**，相对可配置基线 `full`（`{{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP`）LUT 减少 `{{v:v2d_lut_save}}`、FF 减少 `{{v:v2d_ff_save}}`、减少 1 个 DSP48E1，5.0 ns 下 `OOC WNS = {{v:wns_v2d}} ns`、片内 `reg-to-reg WNS = {{v:int_wns_v2d}} ns`（保证频率 200 MHz；片内裕量折算约 `{{v:int_fmax_v2d}} MHz`，估算值）。与仅固化单路线的 `pla_h0p125`（`{{v:lut_h0125}} LUT / {{v:ff_h0125}} FF / {{v:dsp_h0125}} DSP`）相比**并非所有资源都减少**：`v2_direct_seed2` 多 `{{v:d_lut_v2d_vs_h0125}} LUT`（64×16b 种子表/移位器与纯 LUT 指数直查），少 1 个 DSP48E1、少 `{{v:d_ff_v2d_vs_h0125}} FF`，每帧缩短 `{{v:v2d_save_cyc_8}}/{{v:v2d_save_cyc_128}}` 拍（N=8/128）。SAIF 动态功耗的两个参照分开给出（同一批 `N=128` attn 输入向量、同为 120 帧背靠背）：相对**可配置 `full` 网表**运行 `h=0.125` 的负载 `pla_n128_h0125`（`{{v:saif_h0125_dyn}} W`），`v2_dlut_n128`（`{{v:saif_v2d_dyn_128}} W`）低 `{{v:saif_v2d_vs_h0125_save}}`；相对**固化 `pla_h0p125` 网表**的同负载 `pla_h0p125_n128`（`{{v:saif_fix_h0125_dyn}} W`）低 `{{v:saif_v2d_vs_fix_h0125_save}}`。前一个比值含有 `full` 中未被选通的 `i-exp` 等逻辑的开销，不能当作对固化 PLA 的对比；功耗报告按 0.001 W 舍入，这两个百分比的分辨率有限。
- **v2 自然底单遍版**：`v2_online_nat` 占 **`{{v:lut_v2n}} LUT / {{v:ff_v2n}} FF / {{v:dsp_v2n}} DSP / {{v:bram_v2n}} BRAM`**（共享单口 `256×26` ROM 复用，`{{v:bram_v2n}} BRAM`，LUT 与 FF 均低于基线 `full` 且少 1 个 DSP），5.0 ns 下 `OOC WNS = {{v:wns_v2n}} ns`、`INT WNS = {{v:int_wns_v2n}} ns` 零违例收敛。四模式全配置的 `v2_full`（`{{v:lut_v2f}} LUT / {{v:ff_v2f}} FF / {{v:dsp_v2f}} DSP / {{v:bram_v2f}} BRAM`）比 `full` 大，新结构并非在所有目标上都占优。
- **250 MHz 与高频探索**：基线 `full` 在当前 OOC 约束下已收敛的最高约束频点为 **`{{v:fmax_met}} MHz`**（`{{v:fmax_met_period}} ns`，`WNS={{v:fmax_met_wns}} ns`）。在 `4.0 ns`（250 MHz）下，`full_p4p0` 为 `{{v:p4p0_ok}}`（`OOC WNS={{v:p4p0_wns}} ns`、`INT WNS={{v:p4p0_int_wns}} ns`）；`v2_direct_p4p0`（`OOC WNS={{v:wns_v2d4}} ns`、`INT WNS={{v:int_wns_v2d4}} ns`，总/非输出违例 `{{v:fail_v2d4}}/{{v:nonout_fail_v2d4}}`，{{v:ok_v2d4}}）与 `v2_online_nat_p4p0`（`OOC WNS={{v:wns_v2n4}} ns`、`INT WNS={{v:int_wns_v2n4}} ns`，总/非输出违例 `{{v:fail_v2n4}}/{{v:nonout_fail_v2n4}}`，{{v:ok_v2n4}}）如实记录，{{v:v2_p4p0_note}}；进一步收紧至 `3.5 ns` 与 `3.0 ns` 时 `full` 分别为 `{{v:p3p5_ok}}` 与 `{{v:p3p0_ok}}`，可见更高频下片内 `reg-to-reg` 同样存在大量违例端点，不能将高频违例仅归因于输出接口。

![图 5-1 基线分模块资源与基线/v2 全变体整机资源对比（实现后）](figs/fig_resources.png)

#### 5.1.1 跨版本与跨器件实测对照（Vivado {{v:vivado_ver}} Artix-7 / Kintex-7 vs Vivado 2019.2 Zynq-7020）

{{inc:results/cross_device.md}}

### 5.2 周期数与吞吐对比

{{inc:results/regression_summary.md#4.}}

关键提升（200 MHz 实测背靠背帧周期）：
- **短向量（`N=8`）**：基线 PLA 需 `{{v:per_pla_8}}` 拍；`v2_direct_seed2` 降至 **`{{v:per_v2d_8}}` 拍（`iters=2`，−{{v:v2d_save_8}}）** / **`{{v:per_v2d1_8}}` 拍（`iters=1`，−{{v:v2d1_save_8}}）**；`v2_online_nat` 降至 **`{{v:per_v2n_8}}` 拍（`iters=2`，−{{v:v2n_save_8}}）** / **`{{v:per_v2n1_8}}` 拍（`iters=1`，−{{v:v2n1_save_8}}）**；
- **中等与长向量（`N=49/128/256`）**：`v2_online_nat` 在 `iters=2` 下分别仅需 **`{{v:per_v2n_49}}` / `{{v:per_v2n_128}}` / `{{v:per_v2n_256}}` 拍**（`N=128` 达 **`{{v:melem_v2n_128}} Melem/s`**、`N=256` 达 **`{{v:melem_v2n_256}} Melem/s`**）；在 `iters=1` 低延迟档下进一步缩至 **`{{v:per_v2n1_49}}` / `{{v:per_v2n1_128}}` / `{{v:per_v2n1_256}}` 拍**（`N=128` 缩短 `{{v:v2n1_save_128}}`、吞吐 `{{v:v2n1_gain_128}}×` 达 **`{{v:melem_v2n1_128}} Melem/s`**，`N=256` 达 **`{{v:melem_v2n1_256}} Melem/s`**）。

### 5.3 功耗与能效（含逐负载 SAIF 标注）

{{inc:results/perf_energy.md}}

说明：（1）器件静态功耗（约 `{{v:p_static}} W`）为整颗 `{{v:fpga_part}}` 芯片静态底噪，并非本小规模模块独立消耗，故全表同时列出总功耗与仅动态功耗双口径，两种口径不可互换；（2）SAIF 表的每一行都用**该负载自己的门级仿真帧周期**计算四个派生指标（`run_power.py` 从各负载的门级日志取 latency/period 写入 `power_saif*.csv`，`make_tables.py` 独立复算并逐行核对，结果另存 `results/saif_energy.csv`）。上一版报告曾把无掩码的 295 拍套到掩码负载 `v2_nat_mask128` 上，本版按其门级实测 `{{v:per_v2nm_gate}}` 拍更正为 `{{v:pj_v2nm_tot}} pJ/op`、`{{v:gopsw_v2nm_tot}} GOPS/W`（总功耗）与 `{{v:pj_v2nm_dyn}} pJ/op`、`{{v:gopsw_v2nm_dyn}} GOPS/W`（仅动态）；掩码负载的周期取决于掩码模式（回归 `v2_mask` 组里 N=128、2NR 的自然底掩码帧周期为 `{{v:per_v2mask_nat_128}}` 拍），该行只代表这一负载，不能反过来把所有掩码帧都当作 `{{v:per_v2nm_gate}}` 拍。（3）`v2_direct_seed2` 在 `N=128` 负载下 SAIF 动态功耗为 **`{{v:saif_v2d_dyn_128}} W`**，`v2_online_nat` 为 **`{{v:saif_v2n_dyn_128}} W`**；与 `full`/`h=0.125` 及固化 `pla_h0p125` 两个参照的比较见 5.1。（4）没有 SAIF 负载的 (路线, N) 组合只有向量无关估算功耗，不补造 SAIF 数字；全部功耗均为 Vivado 工具估算（OOC 不含 I/O 缓冲），非上板实测。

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

本机单线程 CPU 基线实测（B/C 为两遍 PLA 路线 `h=0.125, iters=4` 的软件；D 与 `v2_direct_seed2` 同算法；E/F 与 `v2_online_nat` 同算法，为本轮新增）：

{{inc:results/cpu_baseline.md}}

{{inc:results/compare.md#1.}}

![图 5-6 N=128 吞吐与每 op 动态能耗对比（CPU vs 基线 vs v2 升级架构）](figs/fig_compare.png)

{{inc:results/compare.md#2.}}

公平性说明（`N=128`，硬件为 200 MHz 背靠背吞吐，CPU 为本批单线程最快值；两批 CPU 计时不可跨批拼接）：

| 硬件 | 软件对照 | 对照性质 | 硬件 / 软件 吞吐 (Melem/s) | 比值 |
|---|---|---|---|---|
| `v2_online_nat`（2NR） | CPU E：自然底单遍 online + 2NR（int64） | **同算法**（逐位一致） | {{v:melem_v2n_128}} / {{v:cpu_natint_128}} | **{{v:v2n_vs_natint}}×** |
| `v2_online_nat`（1NR） | CPU F：自然底单遍 online + 1NR（int64） | **同算法**（逐位一致） | {{v:melem_v2n1_128}} / {{v:cpu_natint1_128}} | **{{v:v2n1_vs_natint1}}×** |
| `v2_direct_seed2`（2NR） | CPU D：直查 LUT + 2NR（int64） | **同算法**（逐位一致） | {{v:melem_v2d_128}} / {{v:cpu_v2int_128}} | **{{v:v2d_vs_v2int}}×** |
| 基线 `full`（PLA h=0.125, 4NR） | CPU C：golden 整数（int64） | **同算法**（逐位一致） | {{v:melem_pla_128}} / {{v:cpu_int_128}} | **{{v:pla_vs_int}}×** |
| `v2_online_nat`（2NR） | CPU B：两遍 PLA 定点算法的 FP32 复现 | 跨算法软件对照（同任务、不同算法） | {{v:melem_v2n_128}} / {{v:cpu_fixed_128}} | {{v:v2n_vs_fixed}}× |
| `v2_online_nat`（2NR） | CPU C：golden 整数（两遍 PLA） | 跨算法软件对照 | {{v:melem_v2n_128}} / {{v:cpu_int_128}} | {{v:v2n_vs_int}}× |
| `v2_online_nat`（2NR） | CPU D：直查 LUT + 2NR（两遍） | 跨算法软件对照 | {{v:melem_v2n_128}} / {{v:cpu_v2int_128}} | {{v:v2n_vs_v2int}}× |
| `v2_online_nat`（2NR） | CPU A：FP32 numpy（AVX2） | 同任务、浮点实现 | {{v:melem_v2n_128}} / {{v:cpu_fp32_128}} | {{v:v2n_vs_fp32}}× |
| `v2_online_nat`（2NR） | CPU I：原生 C `-O3 -march=native`（自然底 2NR） | **同算法原生 C**（全行 bit-exact） | {{v:melem_v2n_128}} / {{v:cpu_cnat_128}} | {{v:v2n_vs_cnat}}×（能效 **{{v:v2n_vs_cnat_eff_dyn}}× 动 / {{v:v2n_vs_cnat_eff_tot}}× 总**） |
| `v2_online_nat`（1NR） | CPU J：原生 C `-O3 -march=native`（自然底 1NR） | **同算法原生 C**（全行 bit-exact） | {{v:melem_v2n1_128}} / {{v:cpu_cnat1_128}} | {{v:v2n1_vs_cnat1}}× |
| `v2_direct_seed2`（2NR） | CPU H：原生 C `-O3 -march=native`（直查 LUT 2NR） | **同算法原生 C**（全行 bit-exact） | {{v:melem_v2d_128}} / {{v:cpu_cdlut_128}} | {{v:v2d_vs_cdlut}}×（能效 **{{v:v2d_vs_cdlut_eff_dyn}}× 动 / {{v:v2d_vs_cdlut_eff_tot}}× 总**） |

（1）上表完整区分了三类软件对照：跨算法软件对照（CPU B/C/D vs online）、同算法 numpy 向量化对照（CPU C/D/E/F），以及本轮新增的**手工编写原生 C（`model/cpu_kernels.c`，`{{v:cpu_c_compiler}}`）单线程对照（CPU G–J，全部 2^20 元素逐位一致）**。（2）在 4.7 GHz 桌面 CPU 上，L1 缓存命中的原生 C `-O3` 同算法查表循环单线程吞吐显著高于单通道 200 MHz FPGA（`c_dlut_o3` 达 `{{v:cpu_cdlut_128}} Melem/s`、`c_nat_o3` 受行内移位重归一串行依赖限制为 `{{v:cpu_cnat_128}} Melem/s`），但单路 FPGA 仅消耗不足 1% 逻辑资源与毫瓦级动态功耗，按标称 `{{v:cpu_w}} W` 估算在动态能效上仍领先 **`{{v:v2n_vs_cnat_eff_dyn}}×`**（总功耗口径 `{{v:v2n_vs_cnat_eff_tot}}×`）；若需绝对吞吐超越高频单核 C，可通过复制多路并行 PE 实现（本工程保持单通道基准）。（3）CPU 功耗未实测，表中使用标称处理器基础功耗 `{{v:cpu_w}} W` 作量级参考，不构成板级实测能效倍数；CPU 计时受负载影响，全部软件行均在同批次测得、不跨批拼接。（4）已发表工作工艺、位宽、PE 数与功能范围各异，仅作背景参照。

### 5.6 单遍 Online Softmax 专项评估（基线 base-2 vs v2 自然底 `e^(q/8)=2^k·M`）

{{inc:results/online_eval.md}}

### 5.7 Attention Mask 完整数据通路专项验证（`EN_MASK=1`）

在 Transformer 因果解码器与变长序列填充场景中，不能简单以输入 `−128` 替代掩码（有效分数同样偏低时仍会分到非零概率）。本设计通过 `EN_MASK=1` 完整支持 `s_axis_tuser` 逐元素掩码，覆盖 PLA、`i-exp`、Direct 95-LUT 与自然底 Online 四条路线，包含：全有效对照、因果后缀掩码、首/尾屏蔽、单有效元素、`x_masked > x_max_valid` 反压保护以及全屏蔽行显式除零保护（`acc=0 → prot=1 → 输出全 0`）。

- **资源、时序与门级 SAIF 实测（200 MHz，5.0 ns）**：
  - `v2_direct_mask`：**`{{v:lut_v2dm}} LUT / {{v:ff_v2dm}} FF / {{v:dsp_v2dm}} DSP / {{v:bram_v2dm}} BRAM`**（相对 `v2_direct_seed2` 为 `{{v:d_lut_v2dm}} LUT / {{v:d_ff_v2dm}} FF`），`OOC WNS={{v:wns_v2dm}} ns` / `INT WNS={{v:int_wns_v2dm}} ns`，因果掩码 `N=128` 负载门级帧周期 `{{v:per_v2dm_gate}}` 拍、SAIF 动态功耗 **`{{v:saif_v2dm_dyn}} W`**（门级仿真 PASS）；
  - `v2_online_nat_mask`：**`{{v:lut_v2nm}} LUT / {{v:ff_v2nm}} FF / {{v:dsp_v2nm}} DSP / {{v:bram_v2nm}} BRAM`**（相对 `v2_online_nat` 为 `{{v:d_lut_v2nm}} LUT / {{v:d_ff_v2nm}} FF`），`OOC/INT WNS={{v:wns_v2nm}} ns`，因果掩码 `N=128` 负载门级帧周期 `{{v:per_v2nm_gate}}` 拍、SAIF 动态功耗 **`{{v:saif_v2nm_dyn}} W`**（门级仿真 PASS）；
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

**F6 v2 架构升级首次布局布线时序违例与精准切分修复（{{v:f6_scope_note}}）。**

| 字段 | 内容 |
|---|---|
| 现象 | v2 三个新变体功能回归一次通过后，在 Vivado {{v:f6_tool}}（`{{v:f6_part}}`，5.0 ns）首次布局布线均报片内 `reg-to-reg` 建立违例：`v2_direct_seed2` `WNS={{v:f6d_wns_b}} ns`（`{{v:f6d_ep_b}}` 端点）、`v2_online_nat` `WNS={{v:f6n_wns_b}} ns`（`{{v:f6n_ep_b}}` 端点）、`v2_full` `WNS={{v:f6f_wns_b}} ns`（`{{v:f6f_ep_b}}` 端点） |
| 定位 | 逐一核查布线后 `timing_paths_reg2reg.rpt` 发现全部违例仅来自两条精确路径：① `softmax_recip` 的 `R_LOD` 单拍串联了 32 项种子 ROM + 桶形移位 + 24-bit `−1` 进位链（10 级逻辑，`5.983 ns`，恰好占满 `rm_reg[23:1]` 全部 23 个违例端点）；② `softmax_online_nat` 的 OUT Stage 1 单拍串联了共享 ROM 地址 mux（扇出 95）+ `256×26` LUT-ROM（LUT6+MUXF7+MUXF8）+ 6-bit 减法 + `>=17` 判零直驱 `FDRE/CE`（`Setup_fdre_C_CE = -0.205 ns`，恰好对应余下 21 个端点，`23+21=44` 零遗漏）；LOAD Stage C 29-bit 移位累加路径为 0 违例 |
| 修复 | ① 在 `softmax_recip.v` 中将种子表演进为 **64×16-bit 256 倍数 `seed−1` 分布式 ROM** 并进一步重定时至 `R_IDLE` 寄存 `seed_hi_r`（`rm0 = {seed_hi_r, 8'hFF} >> sh_r`），在代数上彻底消除 24-bit 减法器与 `R_SEED` 拍且将关键路径一分为二，同时把倒数延迟压至 `iters=2` `{{v:s_recip_v2}}` 拍、`iters=1` `{{v:s_recip_v2_it1}}` 拍；② 在 `softmax_online_nat.v` 中将共享 ROM 的 LOAD Stage A 与 OUT Stage 0 合并为同一组同步输出寄存器（省约 90 LUT 与 23 FF 并取消 `o_zero` 对 `CE` 的门控），本地寄存 `out_sel_q` 隔离 FSM 扇出，将 LOAD Stage B 拆为 B 与 B2，并用 `keep` 锁定 Stage C 移位结构；③ 在 `softmax_top.v` 中为 `s_axis_tready` 增加专用低扇出输出寄存器 `s_tready_r`，并在 `run_synth.py` 中对并行 Vivado 进程施加独立 `_vivado_tmp` / `TEMP` / `XILINX_LOCAL_USER_DATA=no` 隔离彻底根治 F2（本批 24 变体 **{{v:syn_retries_total}} 次重试**），全部改动保持 100% bit-exact |
| 早期首次修复存档（Vivado {{v:f6_tool}} / `{{v:f6_part}}`） | `v2_direct_seed2` `{{v:f6d_wns_a}} ns`、`v2_online_nat` `{{v:f6n_wns_a}} ns`、`v2_full` `{{v:f6f_wns_a}} ns` |
| 本批全量复验（Vivado {{v:vivado_ver}} / `{{v:fpga_part}}`，含 `softmax_recip` 重定时） | `v2_direct_seed2` `OOC WNS={{v:wns_v2d}} ns`、`v2_online_nat` `OOC WNS={{v:wns_v2n}} ns`、`v2_full` `OOC WNS={{v:wns_v2f}} ns`（均 0 违例端点；跨器件 Kintex-7 `{{v:xdev_part}}` 复验见 5.1.1） |
| 证据 | 早期存档：`logs/failures/F6_v2_timing_closure/`；本批：`syn/v2_*/summary.txt`、`timing_paths_reg2reg.rpt`、`build_manifest.json`、`results/cross_device.md` |

### 6.2 AI 使用声明（课程注 (9)）

本项目在小组架构决策与验收标准约束下，分阶段使用 AI 编程助手完成 RTL、测试平台、EDA 自动化脚本、交叉验收与报告整理，全部参与阶段、范围与复核方式如实声明如下：

| 阶段 / 工具 | 使用范围 | 人工与自动化复核方式 | 风险与防范 |
|---|---|---|---|
| 第一至五阶段：基线与第三方验收修订（Devin Claude Fable 5.2 Max → Devin Gemini 4 Hydrogen XHigh → OpenCode Qwen4 Max Preview / Grok 4.7 / Qwen4 Max） | 生成基线 RTL（PLA、`i-exp`、LOD NR、base-2 online）、TB、Vivado 2019.2 流程、F1–F5 修复、`h=0.125` 验收升级、对抗反例与 OOC 分路径组规范 | 与未改动 `golden_model.py` 逐位比对，日志全量留存 | 发现 `h=0.25` 对抗反例与 OOC 边界表述瑕疵并纳入回归与门禁 |
| 分支阶段：v2 协同升级（Antigravity） | 设计并实现 95 项直查 Exp LUT、64×16-bit 256 倍数无减法种子表（1~2 步 NR）、自然底 Online Softmax、全模式 Attention Mask（`EN_MASK=1`）、F6 时序切分与单口 ROM 合并、7 网表全负载 SAIF 与下游 `O=PV` 评估 | 33.49M 全分母穷举验证、独立 `golden_v2.py` 与 xsim 逐位回归 | 分支曾存在回归规模缩水、31/32 端口跨批次混用及不同工具器件（Vivado 2025.2 / `xc7a100t`）问题 |
| 合并验证阶段：独立核查与同批次集成（Devin Gemini 4 Neon XHigh） | 独立核查双工程 RTL/TB/日志/报告，把原工程的回归规模、P0-2 口径与脚本门禁同分支的 v2 架构合并（v2 的 RTL 与模型文件原样继承自分支，未重新设计），修复 `build_report.py` 版本动态覆盖与标题层级缺陷，并在本机 Vivado 2019.2（`xc7z020clg400-1`）全量重跑当时的 `run_all.py` | 当时批次：173,520 条向量逐位回归（45 条 SHA-256 哈希）、20 个变体布局布线、7 网表 22 负载 SAIF 与报告自动生成（提交 `97bb380`） | 独立验收（Devin GPT-6.2 Astra Max，2026-12-06）指出：掩码负载一行能效借错周期、−60.9% 与 5.4× 的比较口径、严格 top-1 与并列感知混称、最终文档晚于全流程日志等问题，均在下一行阶段处理 |
| 本轮修订阶段：按独立验收意见修复（Devin，Claude Fable 5.2 Max，2026-12-07） | ① 新增严格 top-1 可选构建：`rtl/softmax_top1.v`、`rtl/softmax_top.v` 的 `EN_TOP1` 逻辑、`model/golden_top1.py`、`tb/tb_top1.v`、TB 独立严格 top-1 检查、4 个 `top1_*` 回归组与 `scripts/top1_eval.py`；② `run_power.py` 逐负载从门级日志取 latency/帧周期并写入功耗 CSV，`make_tables.py` 逐行复算全部 SAIF 负载的派生指标；③ `baseline_cpu.py` 新增自然底 online 同算法 CPU 实现，固化 `pla_h0p125` 补同负载 SAIF；④ `run_power` / `run_synth` / `run_sweep` / `build_report` 门禁加强，工具版本改为读工具日志头，新增 `make_manifest.py` 与各变体 `build_manifest.json`，`run_all.py` 在最终日志中封存文档哈希；⑤ 报告口径修订。未改动 `model/golden_model.py`，未代填组员信息 | 提交 `cd01f16` 完成 11 步全量重跑（Vivado 2019.2 / `xc7z020clg400-1`），并留存“剩余诚实边界”清单供终审收敛 | 遗留 5 项可收敛的技术边界（全域形式上界、P99 理论下界、`EN_TOP1` 独立公理验证、F2 并行竞争、原生 C `-O3` 基线与跨版本/跨器件复跑）交由下一阶段逐项收口 |
| 终审收敛阶段：剩余诚实边界全项收敛（Antigravity，2026-12-07） | ① 新增 `scripts/verify_bounds.py`：完成全 33,488,896 分母穷举 + 凸包极值定理与 Q.20 上界证明（全域 `MAX ≤ 1.000 LSB`、构造 Direct `1NR` 合法反例 `1.0049 LSB`、验证 `t1_n152_forced_floor` 唯一解定理）、不依赖 `golden_top1.py` 的独立 FP64 公理 RTL 核验，以及 `N=8 uniform` P99 与理想 `FP64→Q0.8` 饱和下界核验；② 新增 `model/cpu_kernels.c`（`gcc -O3 -march=native` 编译，全部 2^20 元素 bit-exact 验证）消除 Python/numpy 开销边界；③ `softmax_recip.v` 种子 ROM 重定时（0 额外拍、200 MHz WNS 显著提升）、`softmax_top.v` 专用低扇出 `s_axis_tready` 输出寄存器、`synth.tcl` 边缘违例后布线 `phys_opt_design`；④ `run_synth.py` 进程级 `_vivado_tmp` / `XILINX_LOCAL_USER_DATA=no` 隔离彻底根治 F2（0 次重试）；⑤ 新增 `scripts/cross_device_check.py` 在同批 Vivado {{v:vivado_ver}} 下完成 Kintex-7 `{{v:xdev_part}}` 跨器件复跑并与历史 Vivado 2019.2 / `xc7z020clg400-1` 形成三方对照。未改动 `model/golden_model.py`，未代填组员信息 | 全量 `run_all.py` 12 步一次通过（`failed steps: none`）：默认构建 `stim/rtl_out` 哈希 `{{v:hash_same}}/{{v:hash_cmp}}` 逐项未变；全部 24 个主平台变体 `{{v:syn_retries_total}}` 次重试；7 个跨器件 Kintex-7 变体与 25 个门级 SAIF 负载全过；`verify_bounds.py` 独立公理核验 `{{v:fb_t1_frames}}` 帧 0 错；`manifest.json` 与 `logs/run_all_final.log` 全部哈希封存 | 所有数据均由本机工具实时运行产出；无物理开发板因此功耗仍为 Vivado 门级 SAIF 估算、CPU 功耗按标称 PBP 假设，已在 6.5 诚实列明 |

### 6.3 小组成员分工与具体贡献（课程注 (7)）

本小组共 4 人，具体贡献统一维护于 `report/members.json`（提交前填写 4 位成员姓名、11 位学号及真实分工后重跑 `scripts/build_report.py` 生成最终 Word）：

| 序号 | 姓名 | 学号 | 具体贡献（提交前填写） |
|---|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} | {{v:m1_contrib}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} | {{v:m2_contrib}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} | {{v:m3_contrib}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} | {{v:m4_contrib}} |

### 6.4 复现说明

环境：Windows，Python 3（`numpy`、`matplotlib`、`python-docx`），MinGW `gcc`（`-O3 -march=native` 编译原生 C 基线），Vivado {{v:vivado_ver}}（可通过 `VIVADO_BIN` 指定路径，通过 `FPGA_PART` 指定主目标器件，默认 `{{v:fpga_part}}`，`XDEV_PART` 指定跨器件复跑目标，默认 `{{v:xdev_part}}`；脚本记录的工具版本取自工具日志头，不由安装路径推断）。在 `softmax_proj_combined/` 目录下运行 `.\run_all.bat` 或 `python scripts/run_all.py` 即可按顺序完成 **12 步**：全量回归、全 `{{v:syn_variants}}` 变体综合实现、跨器件 Kintex-7 复跑、`{{v:gate_variants}}` 网表 `{{v:gate_loads}}` 负载门级 SAIF 功耗、what-if 树、CPU 基线（含原生 C `-O3`）、设计空间扫描、online 评估、边界 / `O=PV` / 严格 top-1 / 全域解析上界证明与独立公理核验、制表、作图、报告构建与证据清单。

- **DCP 不随仓库分发**：根目录 `.gitignore` 忽略 `*.dcp`，普通 `git clone` 得到的工程没有 `syn/*/post_route.dcp`。只重算功耗时必须先 `python scripts/run_synth.py --only <变体>`（或 `--all`）再 `python scripts/run_power.py --variant <变体>`；`run_power.py` 在缺 DCP/网表时直接报错并打印上述步骤，下游 `make_tables.py` / `build_report.py` 通过功耗结果里记录的 DCP 与网表哈希拒绝沿用旧结果。
- **同批证据清单**：`syn/<变体>/build_manifest.json` 记录该变体综合读入的全部 RTL 与 `synth.tcl` 的哈希、generics、器件、工具头版本、重试次数以及 DCP/网表/报告哈希；`results/manifest.json`（`scripts/make_manifest.py`）汇总源 RTL/TB/模型（含 `cpu_kernels.c`）/脚本哈希、工具版本、主器件与跨器件复跑记录、各变体与各 SAIF 负载哈希、回归原始输出哈希、全域解析证明记录与结果文件哈希，并交叉核对“回归、综合、跨器件与功耗用的是同一份源文件与同一工具”。
- **文档封存**：`run_all.py` 在全部 12 步结束后把 `report/report.md`、`report/report.docx`、`results/report_values.json`、`results/manifest.json` 的 SHA-256 写入 `logs/run_all_final.log`；之后若单独重建报告，哈希将与该日志不符（部分运行只写 `logs/run_all_last.log`，不覆盖全流程日志）。
- **跨版本/跨器件验证**：本批在 Vivado {{v:vivado_ver}} 下同时完成了 Artix-7 `{{v:fpga_part}}`（全量 24 变体）与 Kintex-7 `{{v:xdev_part}}`（7 个核心与 250 MHz 变体）实测，并与历史 Vivado 2019.2 / Zynq-7020 `xc7z020clg400-1` 实测快照形成三方对照（5.1.1）；因无物理开发板，未做上板实测。

### 6.5 全域解析上界证明、精度边界、下游 `O=PV` 与客观条件边界

本节先给出覆盖全部合法 INT8 输入空间（∀ N∈[1,256], ∀ q∈[-128,127]^N）的机器可复核解析证明、`EN_TOP1=1` 独立公理 RTL 核验与 `N=8 uniform` P99 理论下界证明（`scripts/verify_bounds.py` 自动生成），再汇总合法输入对抗反例与下游注意力 `O = P·V` 误差传播定量结果（`scripts/analyze_limitations.py` 自动生成）：

{{inc:results/formal_bounds.md}}

{{inc:results/limitations.md}}

**验收指标的达成情况（按构建与指标分列，不合并表述）**：

| 指标（资料包 §7） | 默认构建 `EN_TOP1=0`（验收配置） | 可选构建 `EN_TOP1=1` |
|---|---|---|
| 轨 1：与原 `golden_model.py` 逐位一致 | 满足（PLA / `i-exp` / LOD 路线全量回归）；v2 路线对齐 `golden_v2.py` | **数学互斥**：并列行输出不同于原 golden，已通过不依赖 `golden_top1.py` 的独立 FP64 公理核验（`{{v:fb_t1_frames}}` 帧 0 错） |
| MAX ≤ 1 LSB | **全合法输入空间严格证明成立**（PLA `h=0.125` 4NR ≤ `{{v:fb_pre_pla}}`、Direct 2NR ≤ `{{v:fb_pre_dlut2}}`、自然底 Online 2NR/1NR ≤ `{{v:fb_pre_nat2}}` / `{{v:fb_pre_nat1}}` LSB 舍入前）；Direct `1NR` 合法反例 `{{v:fb_ce1_err}}` LSB 如实标明 | **全合法输入空间严格证明成立**（冲突行必满足 `k ≤ 8`，舍入前误差 `≪ T = 1/64`，全域 `MAX < 1.000 LSB`） |
| 严格 top-1 = 100%（argmax 不变） | **未满足**（本批回归 `{{v:strict_miss_base}}` 帧未命中；原 `golden_model.py` 自身如此） | **全合法输入空间严格满足**：构造性证明 + 独立公理核验 `{{v:fb_t1_frames}}` 帧 0 未命中 |
| 并列感知 top-1 | **全合法输入空间 100%（单调定理）** | **100%** |
| P99 ≤ 0.5 LSB（建议目标） | `N=8 uniform` 为 `{{v:p99_n8_uni}} LSB`（已证明等于理想 `FP64→Q0.8` 饱和下界 `{{v:fb_p99_ideal_n8}} LSB`，硬件额外 P99 增量为 **`0.0000 LSB`**；非饱和子集全 8 组 `≤ {{v:fb_p99_nonsat_max}} LSB < 0.50 LSB`） | 常规分布与默认构建完全一致（0 元素改动）；近并列行见 4.6 |
| sum_dev（不强制为 0） | 如实报告；极端行行和可达 `{{v:pv_ext_sum}}` | 如实报告；`t1_n152_forced_floor` 行和 `0.5977` 已证明为两项约束下的数学唯一整数解 |

**仅剩的客观条件与可选加分边界**：（1）**可选加分项未做**：RMSNorm 复用（需独立 `rsqrt` 定点规格）、多路并行 PE、GPU 基线与 ASIC 物理后端（本题目 `base×1.4` 课程明确不强制后端）。（2）**物理实验条件边界**：因无物理 FPGA 板卡与硬件功率计，所有功耗数据均为 Vivado 布线后门级网表 SAIF（High Confidence）工具估算值，CPU 能耗按标称 PBP `{{v:cpu_w}} W` 作量级参照；OOC 输入 Hold 豁免须在系统级集成至共享时钟树后重签。（3）**提交前人工项**：组员姓名、学号与逐人贡献（课程注 (7)）须由组员本人在 `report/members.json` 填写并重跑流程后提交至 elearning，本脚本不代填。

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
