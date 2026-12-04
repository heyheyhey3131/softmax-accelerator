# 《先进数字集成电路设计》课程设计报告 · 题 13

# 面向 Transformer 的 Softmax 算子定点加速电路

- 题目：设计大模型相关算法的典型算子加速电路关键模块（base×1.4）——Softmax 单算子加速器
- 规格：INT8 输入（S=1/8），N=1…256 运行时可配置，safe softmax，Q0.8 输出，AXI4-Stream 接口
- 完成方式：小组完成，共 4 人（每位组员的具体贡献见 6.3，AI 使用声明见 6.2）；报告生成日期：{{v:date}}
- 工程目录：`softmax_proj/`（RTL、TB、脚本、日志、报告源文件）；本报告中的数据表由 `scripts/build_report.py` 从实测结果文件自动填入

**小组成员**（学号为 11 位数字）

| 序号 | 姓名 | 学号 |
|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} |

## 摘要

Softmax 是 Transformer 注意力中唯一随序列长度二次增长的非线性算子，含 exp 与除法，难以像矩阵乘那样规则并行。本设计实现一个定点 Softmax 加速器：输入缓冲 → 流式求 max → 减 max/域判定 → exp（分段线性 PLA，h∈{1,0.5,0.25,0.125} 运行时可选；或 I-BERT i-exp 无 ROM 路线）→ 累加 → LOD 种子 + Newton–Raphson 倒数 → 乘倒数、round-half-up、饱和 → 输出 FIFO。主要结果（全部为本工程实测）：

- **功能**：RTL 与独立定点参考模型 `model/golden_model.py`（项目规格书附带、未改动副本）的整数输出逐位一致。回归共 {{v:reg_vectors}} 条向量、{{v:reg_elems}} 个输出元素，覆盖 N=8/64/128/256 × 15 种配置（PLA 4 档 h × iters 2/3/4，i-exp × iters 2/3/4）以及任意长度、tlast 变体、帧间重配置、随机反压，并纳入 4 类合法 INT8 对抗边界向量（P0-1）；加分项 online 单 pass 路线（cfg_mode=3，EN_ONLINE 构建）另与扩展 golden `model/golden_ext.py` 逐位一致，覆盖升序/降序到达、acc>2²⁴ 的 LOD 扩展档与两遍路线混排；Attention Mask（EN_MASK）与尾数种子倒数（SEED_LUT）两个可选构建各有独立 golden 与回归组。结果{{v:reg_ok}}；布线后网表在同一 TB 下{{v:gate_ok}}。
- **精度**（定点 vs 高精度浮点参考。项目规格书称 FP32，本工程 `golden_model.softmax_fp32` 实际用 numpy float64 计算，下文沿用该名称并注明这一口径；对 N 与输入分布取最坏）：**验收工作点为 PLA h=0.125、iters=4**，MAX abs 误差 {{v:err_h0125_lsb}} LSB（{{v:ok_h0125}} ≤1/256）。INT8（S=1/8）全部可达值恰落在 h=0.125 网格节点（段内偏移 t=0），PLA 退化为精确查表，消除插值正偏，故该界对全合法 INT8 输入空间成立。原 h=0.25 在段中点对抗输入上 MAX 达 {{v:err_h025_lsb}} LSB（{{v:ok_h025}}，见 4.4/5.4 的反例）；规格书默认 h=0.5 为 {{v:err_h05_lsb}} LSB（{{v:ok_h05}}），i-exp 为 {{v:err_iexp_lsb}} LSB（{{v:ok_iexp}}）。**top-1 须限定为并列感知口径**（最大输入位于输出并列最大值集合内）：全部配置并列感知 top-1 {{v:top1_min}}；随机+边界大样本严格 top-1 最低 {{v:top1_strict_min}}，但在 N=256 近并列对抗输入下 Q0.8 把全行折叠为同一编码、严格 argmax 索引会偏移（该单向量严格 top-1=0，并列感知仍成立），如实披露。规格书 §7.3 的 P99≤0.5 LSB 是次要目标，N=8/64 未完全闭合，见 4.4。
- **实现**（Vivado 2019.2，xc7z020clg400-1，OOC 综合 + 布局布线）：{{v:lut}} LUT / {{v:ff}} FF / {{v:dsp}} DSP48E1 / {{v:bram}} BRAM；200 MHz 约束下 WNS={{v:wns}} ns，违例端点 {{v:fail_ep}} 个。只有 `results/synth_summary.md` 中该变体的“输入delay缺失”为 0 时，这个 WNS 才覆盖输入、内部与输出路径（见 5.1、6.1 的 F5）。约束收紧到 4.0 ns 时 {{v:p4p0_desc}}。
- **性能/能效**：N=128 每向量 {{v:cyc_pla_128}} 拍（帧周期 {{v:per_pla_128}} 拍），200 MHz 下 {{v:melem_128}} Melem/s；片上总功耗 {{v:p_total}} W（动态 {{v:p_dyn}} W，验收点 h=0.125 的 SAIF 标注动态 {{v:saif_h0125_dyn}} W），{{v:pj_tot_128}} pJ/op、{{v:gopsw_tot_128}} GOPS/W（总功耗口径）。与同机 CPU 上“同算法 FP32 复现”相比吞吐为 {{v:ratio_vs_fixed}}×；与 numpy FP32 softmax 相比，本批次最快值吞吐为 {{v:ratio_vs_fp32}}×（中位数口径见 5.5），每 op 能耗在 CPU 按标称 PBP 估算的假设下约为其 1/{{v:e_ratio_tot}}（非实测功耗，见 5.5 口径说明）。
- **加分项 online 单 pass（base-2 移位 renorm）**：同一数据通路增加 cfg_mode=3，LOAD 遍同步完成 running max/sum，省去独立 EXP 遍。N=128 帧周期 {{v:per_on_128}} 拍（两遍 PLA 为 {{v:per_pla_128}} 拍，缩短 {{v:on_save_128}}，吞吐 {{v:on_gain_128}}×）；对 FP base-2 softmax 的 MAX abs 误差 {{v:on_err_lsb}} LSB、top-1 {{v:on_top1}}；EN_ONLINE 构建 {{v:on_lut}} LUT / {{v:on_ff}} FF / {{v:on_dsp}} DSP，5 ns 约束{{v:on_met}}（详见 5.6）。
- **未完成项**：加分项 RMSNorm 复用未实现（见 6.5）；未做 GPU 基线、上板实测与 ASIC 后端。功耗均为 Vivado 估算，不是板上实测。Attention Mask（5.8）与尾数种子倒数（5.9）为可选扩展，已实现并独立验证；组员姓名/学号/贡献待提交前填写（6.3）。

### 验收配置卡

复现验收请使用下表配置。项目规格书字面默认 h=0.5（MAX 误差 {{v:err_h05_lsb}} LSB）与原 h=0.25（段中点对抗输入下 {{v:err_h025_lsb}} LSB）均不满足 ≤1/256，故验收工作点升级为 h=0.125。

| 项 | 两遍主设计（验收） | online 加分项 |
|---|---|---|
| 构建 | `full`，EN_ONLINE=0 | `full_online`，EN_ONLINE=1 |
| cfg_mode | 0（PLA） | 3（base-2 单 pass） |
| cfg_h | 3（h=0.125） | 不使用 PLA 步长 |
| cfg_iters | 4 | 4 |
| 时钟 | 200 MHz（5 ns），非时钟端口外部延迟 = 周期的 20%（OOC 口径，见 5.1） | 同左 |
| N=128 预期 | 帧周期 {{v:per_pla_128}} 拍，MAX {{v:err_h0125_lsb}} LSB，并列感知 top-1 100% | 帧周期 {{v:per_on_128}} 拍，相对两遍缩短 {{v:on_save_128}}；轨 2 参照是 FP base-2，不是 e 底 |
| 不作为验收的配置 | h=0.5（{{v:err_h05_lsb}} LSB）、h=0.25（对抗输入 {{v:err_h025_lsb}} LSB）、h=1、i-exp（{{v:err_iexp_lsb}} LSB）、iters≤3 | base-2 误差只对 FP base-2 评估，不与 e 底 softmax 混算 |

## 1 背景与现状

### 1.1 算法类别与发展：从“分类头里的一次 softmax”到“每个注意力行一次 softmax”

深度学习的主流算子随模型结构而迁移。卷积网络（CNN）时代，计算量集中在卷积/全连接的乘加（GEMM），softmax 只在网络末端的分类头出现一次，向量长度等于类别数，对延迟几乎没有贡献。Transformer（BERT、GPT 系列、ViT）把序列建模交给自注意力：每个 head 先算 N×N 的分数矩阵 QKᵀ/√d，再对**每一行**做 softmax，然后乘 V。于是 softmax 从“每次推理 1 次”变成“每层 × 每 head × 每行 1 次”，并且行长度就是序列长度 N。大语言模型把上下文从 512 推到 8K、128K 之后，这一项不再能忽略。与之并列的归一化算子（LayerNorm/RMSNorm）同样是“行级归约 + 超越函数（开方/倒数）”的结构。

### 1.2 算子位置与复杂度

softmax(x)ᵢ = e^{xᵢ} / Σⱼ e^{xⱼ}；工程上用 safe softmax：先减 m=max(x) 再求 exp，避免上溢。每个 head 的 softmax 元素数为 N²，h 个 head 为 hN²，即复杂度 O(hN²)；LayerNorm/RMSNorm 为 O(N·d)。它与 GEMM 的本质区别有三点：（1）每行要先做一次**数据相关的归约**（max、Σ），再回头处理每个元素，是多遍结构；（2）逐元素含 exp，整行含一次除法（或倒数）；（3）中间量动态范围大，定点化需要专门设计。

### 1.3 占比证据（文献）

- GPU 上 softmax 的延迟占比随序列长度上升，8192 tokens 时超过 30%（Kim et al., Electronics 2025, Fig.3；该文摘要原话为非线性函数“increasingly dominating inference latency, especially for long sequences”）。
- CPU 上 LayerNorm 的占比长期高于 softmax，主因是并行度低与不规则访存，而不是算术量（同文 Fig.2）。
- 面积权重：TPU 曾为占比不到 1% 的非线性运算分配约 20% 的面积（TEA-S 引言所述），说明非线性单元的面积/功耗权重远高于其运算次数占比。
- decode 阶段 GEMM 受存储带宽限制后，非线性算子的相对占比进一步上升（Electronics 2025 / Micromachines 2026 引言）。

上述数字均引自文献，本项目没有复测；其中正文图表中的数字（30%@8192、Fig.2 的结论、TPU 20%）沿用项目规格书摘录，本次只核对到题名与摘要一级（见 1.6）。

### 1.4 本机实测佐证

为了不只依赖文献，在本机（{{v:cpu_name}}，numpy {{v:cpu_numpy}}，单线程）做了一个量级测量（`scripts/baseline_cpu.py`）：FP32 safe softmax 每元素 {{v:cpu_fp32_ns}} ns（N=128，批量向量化），而单线程 sgemm 每次乘加 {{v:gemm_ns}} ns。也就是说**一个 softmax 元素的软件开销约等于 {{v:gemm_ratio}} 次乘加**；而注意力里每个分数元素的 QKᵀ 只需要 d_k 次乘加（d_k=64 时约 {{v:gemm_dk64}} ns）。在这套通用软件栈上，softmax 一项就与分数计算同量级甚至更高。需要说明：numpy 的 softmax 是多遍扫描并生成临时数组，这个比值偏悲观，只能作为量级佐证，不能替代文献在优化框架上的占比数据。

### 1.5 硬件加速现状回顾

现有工作大致分五条路线（数字均为各文献自报，口径见 5.5）：

| 路线 | 代表工作 | 做法 | 特点 |
|---|---|---|---|
| 固定域分段线性（PLA） | Electronics 2025；TEA-S 2023 / PLAC | x∈[−16,0] 均匀分段，ROM(w,b)+一次乘加 | 结构规则、分段数可调；Electronics 为 32 PE 共享数据通路、50 MHz |
| ln2/base-2 范围缩减 + 多项式 | I-BERT（i-exp） | x=−z·ln2+p，二阶多项式，结果右移 z | 无 ROM、纯整数；需常数除法与两次乘 |
| base-2 替换 + online 归一化 | Softermax；Milakov & Gimelshein | 2^x 代替 e^x，单遍维护 running max/sum，renorm 为移位 | 单 pass；改变了函数，需微调或接受误差 |
| LUT / 对数域、去除法器 | Micromachines 2026（bipartite LUT + LOD）；ITA；ScienceChina 2024 | 查表、对数域减法或“乘+移位”代替除法 | 面积小；精度/适用位宽受限 |
| 高精度迭代 | ReHIT 2025 | 高基迭代 + Taylor，FP16/32/64 | 0.78 ULP 级精度，面积/延迟代价高 |

另有把 Softmax/LayerNorm/RMSNorm 统一到一个整数向量引擎的趋势（MIVE，arXiv:2606.17781），以及在 RISC-V 指令集层面加速 exp 的路线（VEXP）。共同结论是：INT8 量化推理下，exp 用 1–2 次乘加级的近似即可满足精度，瓶颈转移到**归约与多遍结构的组织**以及**除法的替代**上。

### 1.6 加速必要性与本设计目标、引用核对

综合 1.2–1.5，选 softmax 做专用加速的理由是：（1）复杂度随序列二次增长，长上下文下不可忽略；（2）行级归约 + 数据相关的 max/Σ 使通用 SIMD 难以满载，而专用流式数据通路可以把归约与 exp 重叠；（3）exp/除法在通用处理器上是多指令序列或特殊函数，定点近似后只需 1–2 次乘加和移位，面积与能耗都能显著下降。本设计的目标是：在 INT8→Q0.8 口径下做到与定点 golden 逐位一致、输出误差 1 LSB 量级、200 MHz 无违例，并用可配置的 h/iters 与两条 exp 路线给出面积—精度的设计空间数据。

引用核对（2026-12-01，用 arXiv API 与 OpenAlex 检索，原始返回保存在 `logs/citation_check/`）：

| 文献 | 核对到的内容 | 未核对/存疑 |
|---|---|---|
| I-BERT, arXiv:2101.01321 | 题名、作者、ICML 2021；摘要含 2.4–4.0× 加速 | i-exp 系数取自独立定点参考模型 golden，未逐字比对正文 |
| Softermax, arXiv:2103.09301 | 题名；摘要含 2.35× 能效、0.90× 面积 | — |
| ITA, arXiv:2307.03493 | 题名；摘要含 16.9 TOPS/W、5.93 TOPS/mm²、22 nm | — |
| Milakov & Gimelshein, arXiv:1805.02867；arXiv:2111.10770；2501.13379；VEXP 2504.11227；MIVE 2606.17781 | 题名、作者、日期均与项目规格书一致 | 正文数字未用到 |
| Electronics 2025, doi:10.3390/electronics14122337 | 题名、期刊；摘要含 VU37P、Softmax 7.6×、<1% 精度损失 | 22,654 LUT/128 DSP/50 MHz、GPU 4.6×、30%@8192 出自正文，沿用项目规格书摘录 |
| TEA-S, doi:10.1109/TCSII.2023.3265710 | 题名；摘要含 90 nm、0.5 GHz、3052 µm²、487 | TPU 20% 面积的说法在引言，未核对 |
| ReHIT, doi:10.1109/tvlsi.2025.3566433 | 题名；摘要含 1.34、3.97、28 nm、0.78 ULP | 题名为“FPGA-Based Softmax Accelerators”，28 nm 指标的具体口径未读正文 |
| APCCAS 2025；ScienceChina 2024；Micromachines 2026（doi:10.3390/mi17010084）；Chen TVLSI 2023 | 题名、出处一致；APCCAS 摘要含 75%/43% | ScienceChina 的 −23.45%/−17.39% 与 APCCAS 的 ≤1.2% 未在摘要中检出，沿用项目规格书 |

## 2 方案选择

### 2.1 候选方案与打分

对项目规格书 §4.1 的六条 exp/归一化路线按五个维度定性打分（1–5，5 最好；“复杂度”分高表示实现与验证简单）。打分是开工前的工程判断，其中 PLA 与 i-exp 两条在本项目中都做了实现，结论由 5.4 的实测数据复核。

| 路线 | 面积 | 吞吐/流水友好 | 精度（Q0.8 输出） | 复杂度 | 可参考/可验证 | 合计 | 取舍 |
|---|---|---|---|---|---|---|---|
| PLA（ROM + 1 MAC） | 4 | 5 | 4 | 5 | 5 | 23 | **MVP 主路线**：h 可调，误差可证，有 golden |
| bipartite LUT | 3 | 5 | 5 | 4 | 3 | 20 | 不做：INT8 输入只有 129 个域内取值点，h=0.125 的 PLA 已退化为精确查表，再加表无收益 |
| i-exp 多项式 | 3 | 4 | 4 | 3 | 5 | 19 | **做（加分 1）**：作为无 ROM 对照，量化 ROM 与算术的代价 |
| base-2 + online | 5 | 5 | 2 | 3 | 4 | 19 | **做（加分 2）**：已实现并单独验证，见 5.6。它改变了函数（base-2，不是 e 底近似），轨 2 用 FP base-2，不与 PLA 的 e 底误差混算 |
| 对数域 shift-sub | 5 | 4 | 2 | 3 | 3 | 17 | 不做：精度依赖位宽与微调，难以与给定 golden 逐位对齐 |
| Taylor 高精度迭代 | 1 | 2 | 5 | 1 | 2 | 11 | 不做：面向 FP 精度，对 Q0.8 输出过精 |

倒数的三种候选：真除法器（面积、延迟最大）、倒数 LUT（Electronics 2025 的做法，需要对数均匀的大表）、LOD 种子 + Newton–Raphson（只要一个乘法器，可与 requant 复用）。选第三种，迭代次数做成运行时可配。

### 2.2 选定方案

- exp：PLA，域 [−16,0]，h 由 `cfg_h` 运行时选择（四张系数表共 240 项 × 32 bit）；`cfg_mode=1` 切到 i-exp。
- 归约：max 与 Σ 都在流上完成（1 元素/拍）。
- 倒数：LOD 种子 + NR，`cfg_iters` 可配；两次乘法与 requant 的乘法共用一个流水乘法器。
- 两 pass 结构（先 max，再 exp/sum，再输出），输出 Q0.8、round-half-up、饱和。
- 输出和不强制为 1：Q0.8 逐元素舍入会使 Σ 偏离 1（N=256 时平均偏差约 {{v:sumdev_256}}，极端合法输入下可达 1.4961，见 5.4 表 C 与附录 B）。默认 bit-exact 通路**不做**余数修正以保持与 golden 逐位一致、并列感知 top-1=100%；需要严格归一的下游可用已验证的“最大元素吸收余数”后处理（公式与取舍见 6.5 及附录 B）。

### 2.3 关键微架构决策及依据

| 决策 | 备选 | 选择与依据（数据来源） |
|---|---|---|
| max / Σ 的归约结构 | 项目规格书字面的 log2N 级归约树 | 流式归约。输入是 8 bit 串行流，树没有并行数据可用也不省周期；把“寄存器缓冲 + 逐级插寄存器的树”单独综合（N=256）：max 树 {{v:tree_max_lut}} LUT / {{v:tree_max_ff}} FF，sum 树 {{v:tree_sum_lut}} LUT / {{v:tree_sum_ff}} FF，而本设计整机才 {{v:lut}} LUT / {{v:ff}} FF（`results/whatif_tree.md`） |
| OUT 遍的 e_q 来源 | 在 EXP 遍把 e_q 存进 256×17 bit 的 e_buf | 重算：OUT 遍把 in_buf 再过一次 sub_clamp→exp 流水线。不增加存储，exp 单元在两遍之间复用 |
| 乘法器数量 | NR 4 个 + requant 1 个（项目规格书预估 3–6 DSP） | 一个共享乘法器：NR 的 s·r、r·δ 与 requant 的 e·r 都以 r 为一个操作数且时间上不重叠。整机 {{v:dsp}} 个 DSP48E1（PLA MAC 1 + 共享乘法器 2） |
| r 的 25 bit 问题 | 25×25 无符号乘法（4 个 DSP 或外加修正加法器） | 保存 rm=r−1（24 bit），r·b = rm·b + b；“+b”与舍入常数 2³¹ 拼接后走 DSP 的 C 端口，无任何 fabric 加法器（见 3.5） |
| 输出反压 | 全流水线随 tready 停顿（tready 扇出到所有流水寄存器的 CE） | credit + 32 深 FIFO：已发射未送出的元素数 <32 才发射下一个，流水线自由运行，tready 只进 FIFO |
| i-exp 的 ÷177 | 乘倒数常数（13×13 乘法）再回乘、相减 | 基 4 恢复除法（并行减法器 + 选择），同时得到商 z 与余数，3 级流水 |
| in_buf | BRAM | 分布式 RAM（256×8=2 Kbit，约 60 LUT），整机不占 BRAM |

### 2.4 与项目规格书 §5 规格的偏差

| 规格条目 | 本实现 | 原因 |
|---|---|---|
| max_tree：log2N 级、约 N/2 个比较器；MAX 状态 log2N 拍 | `softmax_max`：1 个比较器，随 LOAD 逐拍更新；MAX 状态固定 1 拍 | 见 2.3 第 1 行 |
| sum_tree：17 bit 加法树、逐级插寄存器 | 25 bit 累加器（单级进位链，时序裕量充足） | 同上；“EXP 吞吐 1 elem/cycle”保持不变 |
| RECIP：iters 拍 | 2 + 10·iters 拍（iters=4 实测 {{v:s_recip_128}} 拍） | 200 MHz 下 24×25 乘法需 4 级流水，每次迭代 2 次乘法 |
| cycles ≈ 3N + log2N + 5（N=128 约 397） | 3N + {{v:cyc_const_pla}}（PLA）/ 3N + {{v:cyc_const_iexp}}（i-exp），N=128 实测 {{v:cyc_pla_128}} | exp/乘法/FIFO 的流水延迟与多周期 NR |
| 除零保护“all_min 触发保护路径” | 保护逻辑保留（acc<65536 时取 65536），但在 safe softmax 下**不可达**：最大元素恒有 e_q=65536。all_min 时各元素 e_q 均为 65536，并不除零。保护路径在倒数单元级 TB 中直接注入 acc<65536 验证 | 项目规格书用例表的描述对 safe softmax 不成立，如实说明 |
| cfg_mode=2（RMSNorm） | 未实现，cfg_mode[1] 保留 | 加分项未完成 |
| cfg_N 8..256 | 1..256 任意长度；tlast 提前到达则按实际长度处理；0 按 1、>256 按 256 | 注意力行长度是任意的 |

## 3 微架构与 RTL

### 3.1 顶层框图与模块

![图 3-1 数据通路框图（rtl/softmax_top.v）](figs/fig_arch.png)

RTL 为可综合 Verilog-2001，共 14 个文件（顶层 `softmax_top` + 13 个子模块，`rtl/`）。其中 `softmax_online_acc.v` 只在 `EN_ONLINE=1` 时被例化，`softmax_seed_rom.v`（SEED_LUT 尾数种子表）只在 `SEED_LUT=1` 时被例化，默认构建均不含这些路径；`softmax_pla_rom.v` 由 `model/gen_pla_rom.py` 调用 golden 的 `pla_coeffs()` 生成，`softmax_seed_rom.v` 由 `model/gen_seed_rom.py` 生成。各实例的功能与实现后资源如下（主设计 full 变体；online 累加器与种子 ROM 不在该变体的层次报告里）：

{{inc:results/modules.md}}

### 3.2 FSM

![图 3-2 主 FSM 与各状态周期占用（RTL 仿真实测，PLA，iters=4）](figs/fig_fsm.png)

| 状态 | 动作 | 退出条件 | 周期数（N=128 实测） |
|---|---|---|---|
| IDLE | 等 start（电平敏感）；锁存 cfg_N/mode/h/iters，清标志 | start=1 | 帧间 1 拍 |
| LOAD | s_axis_tready=1；每拍写 in_buf、更新流式 max | 收到 tlast 或计数达到 cfg_N | {{v:s_load_128}} |
| MAX | max 已就绪；清 acc、读指针 | 固定 1 拍 | {{v:s_max_128}} |
| EXP | 第 2 遍：in_buf→sub_clamp→exp→acc，1 元素/拍 | 末元素的 e_q 已累加 | {{v:s_exp_128}} |
| SUM | acc 就绪，启动倒数单元 | 固定 1 拍 | {{v:s_sum_128}} |
| RECIP | 除零保护、LOD 种子、iters 次 NR（共享乘法器） | 倒数单元 done | {{v:s_recip_128}} |
| OUT | 第 3 遍：in_buf→sub_clamp→exp→×r→饱和→FIFO→m_axis（credit 反压） | 末拍（tlast）被下游接收 | {{v:s_out_128}} |

合计 {{v:cyc_pla_128}} 拍/向量（从 LOAD 第 1 拍到最后一个输出拍），背靠背帧周期 {{v:per_pla_128}} 拍。一般式：PLA 为 3N+{{v:cyc_const_pla}}，i-exp 为 3N+{{v:cyc_const_iexp}}（iters=4；每减少一次 NR 迭代少 10 拍）。

### 3.3 接口与配置寄存器

| 信号 | 方向 | 位宽 | 说明 |
|---|---|---|---|
| clk / rst_n | in | 1 / 1 | 单时钟；同步复位、低有效（只复位控制寄存器） |
| s_axis_tdata / tvalid / tready / tlast | in/in/out/in | 8/1/1/1 | INT8 输入流（S=1/8）；tready 只在 LOAD 为 1，不依赖 tvalid |
| s_axis_tuser | in | 1 | Attention Mask（仅 EN_MASK=1 构建有效）：1=有效元素，0=屏蔽；屏蔽项不参与 max/sum、输出 0，全屏蔽行输出全 0（5.8）。EN_MASK=0 时忽略 |
| m_axis_tdata / tvalid / tready / tlast | out/out/in/out | 8/1/1/1 | Q0.8 输出流；tvalid/tdata/tlast 由寄存器直接驱动，握手前保持不变 |
| cfg_N | in | 10 | 向量长度 1..256（0 按 1、>256 按 256）；帧起始时锁存 |
| cfg_mode | in | 2 | 0：softmax-PLA；1：softmax-i-exp；3：online 单 pass base-2（仅 EN_ONLINE=1 构建）；2 保留（RMSNorm 未实现） |
| cfg_h | in | 3 | PLA 步长 h=2^(−cfg_h)，cfg_h=0..3 对应 h=1/0.5/0.25/0.125 |
| cfg_iters | in | 3 | NR 迭代次数（推荐 4；2..4 为规格范围，0..7 均按 golden 的 recip_int(iters) 实现） |
| start | in | 1 | IDLE 下电平敏感；保持为 1 即背靠背处理 |
| busy / done | out | 1 / 1 | busy：非 IDLE；done：最后一个输出拍被接收后置 1，下一次 start 清零 |
| err_sat / sat_cnt | out | 1 / 16 | 本帧有输出饱和（256→255）；复位以来的饱和事件计数（饱和型计数器） |
| err_tlast | out | 1 | 输入 tlast 位置与 cfg_N 不一致（提前或缺失），仅作提示，帧仍按实际长度处理 |

配置寄存器采用项目规格书允许的“简单 reg”方式（端口直接给值、帧起始锁存），没有做 AXI4-Lite 外壳。综合参数 `FIX_MODE`、`FIX_H` 用于生成单路线变体（5.1、5.4）；`EN_ONLINE`（online 单 pass）、`EN_MASK`（Attention Mask，5.8）、`SEED_LUT`（尾数种子倒数，5.9）为可选扩展开关，默认 0 时构建与主设计逐位一致、资源不变。验收推荐 cfg_h=3（h=0.125）、cfg_iters=4。

### 3.4 定点格式（与 RTL 实际位宽一致）

| 信号 | 格式 | 位宽 | 说明 |
|---|---|---|---|
| q_in | INT8 有符号 | 8 | x=q/8，范围 ±16 |
| d = max−x；s = x−max | 整数 | 8；9 | 两个差并行计算；域内 ⇔ −128≤s≤0 |
| n = −q_x；u = q_x+4096 | Q8.8 | 13；13 | i-exp 用 n，PLA 用 u；域外元素只带 zero 标志、不进入数据寄存器 |
| w / b（ROM） | Q0.16 | 16 / 16 | b 为 t 域截距 e^{x0}（与 golden 一致） |
| t | Q8.8 | 9 | 段内偏移 0..h_q（x=0 时取 h_q） |
| e_q | Q0.16 无符号 | 17 | 0..65536（含 1.0） |
| acc / s_q | Q0.16 | 25 | Σe_q ≤ 256·65536 = 2²⁴ |
| r（存为 rm=r−1） | Q0.24 | 25（rm 24） | 2¹⁶ ≤ r ≤ 2²⁴ |
| δ = 2²⁴ − sr | Q0.24 | 24 | 0 ≤ δ < 2²³ |
| p（乘积） | Q0.40 | 50 | (rm+1)·b + rnd·2³¹ |
| q_out | Q0.8 无符号 | 8 | 0..255 |

### 3.5 数据通路实现细节

**sub_clamp。** 并行计算 d=max−x 与 s=x−max（9 bit 补码）。域判定与 PLA 操作数都不需要第二条进位链：域内 ⇔ ~s[8] | s[7]；u>>5 = 128+s = {~s[7], s[6:0]}。x−max<−16 的元素置 zero 标志，其后各级数据寄存器的使能为 vld & ~zero，域外元素不会让 ROM/DSP 翻转（操作数隔离），在输出级直接给 e_q=0。

**exp_pla（6 级）。** A：按 h 取段号 idx 与段内偏移 t（u==4096 即 x=0 时 idx 钳到末段、t=h_q）；B：LUT-ROM 查 (w,b) 并寄存在 fabric；C–E：一个 DSP48E1 完成 e=(w·t+{b,8'h80})>>8，其中把舍入常数 128 与 b<<8 拼接成加数，省掉一级加法；F：钳位到 65536、处理 zero。

**exp_iexp（9 级，无 ROM、无 DSP）。** ①–③ 基 4 恢复除法求 z=n/177 与余数（除数倍数 1416/2832、354/708/1062、177，并行减法后选择），并行算出 u=346−rem 的两个候选；④–⑤ u² 拆成 uh²·2¹⁰+uh·ul·2⁶+ul²（4×4、4×5、5×5 小乘法）；⑥–⑦ 92·sq+5771392 拆成 (80·sq+K)+12·sq 两级加法，其中 K 合并了舍入常数与 22544<<8；⑧–⑨ 右移 z 拆成粗移（z[4:2]）与细移（z[1:0]），最后钳位。每级只有一条进位链。

**recip。** s_q=max(acc,65536)；LOD 直接在 acc 上做：设最高位 1 在第 p 位，k=p−16+(acc≠2^p)，不需要 acc−1 的减法器；种子 rm0=0xFFFFFF>>k（即 r0=2^(24−k)）。NR 的第二个乘积改写为 r←r+((r·δ)>>24)，δ=2²⁴−sr，与 golden 的 r·(2·2²⁴−sr)>>24 恒等（r·2²⁴ 无截断）。每次乘法占 5 拍（4 级乘法器 + 1 级结果寄存）。

**mul25（共享乘法器，2 个 DSP48E1，4 级）。** p=(rm+1)·b+rnd·2³¹。DSP1：rm·b[16:0]+{rnd,6'b0,b}；DSP2：rm·b[24:17]+(p_lo>>17)。r 之所以要 25 bit 只因为 r=2²⁴ 这一个值（acc=65536，即 one-hot 输出），它放不进 DSP 的 24 bit 无符号 A 端口；改存 rm=r−1 后“+b”项与舍入常数在 C 端口上按位拼接，乘法器之外没有任何加法器。RECIP 时 rnd=0，OUT 时 rnd=1。

**requant。** 乘法器已含舍入，输出级只做饱和：ovf=|p[49:40]，q=ovf?255:p[39:32]，并产生 sat 脉冲。

**out_fifo 与 credit 反压。** OUT 遍中“已从 in_buf 发射、尚未被下游接收”的元素数用一个计数器记录，小于 32 才发射下一个元素，所以 32 深 FIFO 永不溢出，m_axis_tready 不需要去停顿 15 级流水线。FIFO 用分布式 RAM 加一级输出寄存器。

### 3.6 接口时序

![图 3-3 RTL 仿真波形（由 VCD 绘制）：上为无反压的 PLA 帧，下为带随机反压的 i-exp 帧](figs/fig_wave.png)

## 4 验证

### 4.1 验证策略

按项目规格书 §7 分两条轨，并加一层门级验证：

- **轨 1（功能）**：RTL 输出与 `golden_model.py` 的整数输出逐位比较。期望值由 `scripts/gen_vectors.py` 直接调用独立定点参考模型 golden 的函数生成（`model/golden_model.py` 是未改动的副本，SHA-256 与项目规格书文件一致）；TB 内逐元素比较，同时把 RTL 输出转储到文件，由 Python 再独立比对一次。TB 还逐帧比较内部节点 acc 与 r，检查 NR 收敛断言、标志位与 AXI4-Stream 保持性。
- **轨 2（算法）**：定点输出与 FP softmax 的误差（MAX/P99/mean/sum_dev/top-1），直接用 **RTL 的实际输出**计算，N 与分布分列。
- **单元级**：exp 两条路线对整个操作数域（n=0..4096 的每一个 Q8.8 值，而不只是 INT8 可达的 32 的倍数）× 4 档 h 做穷举；倒数单元对边界值、随机值与 acc<65536 的保护路径逐一比对；共享乘法器用随机与边界操作数自检。
- **门级**：布线后功能网表（unisim 原语）跑同一个自校验 TB，同时为功耗估算记录翻转率。

仿真器为 Vivado xsim 2019.2；随机种子固定（基值 20261201），`python scripts/run_regression.py` 一条命令完成全部步骤并返回通过/失败码。

### 4.2 用例与回归矩阵

每个 N∈{8,64,128,256}、每种配置（PLA h=1/0.5/0.25/0.125 × iters 2/3/4，i-exp × iters 2/3/4，共 15 种）都跑：6 条边界向量（all_equal、one_dominant、all_min、alternating、ramp、sparse_peak）+ uniform INT8 随机 + attn 分布（N(0,4) 量化）随机；其中约 3/16 的随机帧带输入 tvalid 空拍或输出 tready 反压。规格默认配置（PLA h=0.5、iters=4）每个 N 跑 2000+2000 条随机向量，其余每种配置 1000+1000 条。此外：

- misc 组：N=1,2,3,5,7,9,13,31,100,129,200,255 等任意长度；tlast 提前（cfg_N 大于帧长）；不发 tlast（靠计数结束）；cfg_N=0 与 >256；iters=0,1,5,6,7；逐帧随机切换 N/路线/h/iters/反压方式（运行时重配置）。
- 单路线变体：`FIX_MODE/FIX_H` 生成的 5 个综合变体各自过一遍缩减回归，保证用于面积对比的网表功能正确。

### 4.3 轨 1 结果：bit-exact

本次回归（{{v:reg_mode}}）共 {{v:reg_groups}} 个仿真组、{{v:reg_vectors}} 条向量、{{v:reg_elems}} 个输出元素，用时约 {{v:reg_minutes}} 分钟，结论：{{v:reg_ok}}。

单元测试：

{{inc:results/regression_summary.md#1.}}

顶层回归：

{{inc:results/regression_summary.md#2.}}

### 4.4 轨 2 结果：定点 vs 高精度浮点参考（由 RTL 输出计算）

{{inc:results/regression_summary.md#5.}}

结论：**并列感知 top-1 在全部配置下为 100%**（最大输入位于输出并列最大值集合内）；随机+边界大样本严格 top-1 最低 {{v:reg_top1_strict_min}}，而 N=256 近并列对抗单向量下 Q0.8 把全行折叠为同一编码、严格 argmax 索引偏移（见上表 adversarial 行，并列感知仍 100%），属粗量化固有行为而非 RTL 缺陷。MAX abs 是否达到 1 LSB 取决于 exp 近似与输入：验收点 h=0.125 为 {{v:err_h0125_lsb}} LSB（1 LSB 最坏值来自饱和——概率恰为 1.0 的元素只能表示成 255/256）；h=0.25 在段中点对抗输入上达 {{v:err_h025_lsb}} LSB（超 1 LSB），h=0.5 约 {{v:err_h05_lsb}} LSB，与 5.4 的 golden 扫描一致。上表“FP32”列名沿用项目规格书，参照值由 `np.float64` 计算，不是 IEEE-754 binary32。

**对抗边界口径（P0-1）**：上表 adversarial 行是 4 类合法 INT8 反例（N=128 [0,-37×127]、N=236 [0,-57×235]、N=256 [-1,0,-1×254]、N=255 [0×8,-28×247]），已纳入定向回归。它们把“原随机+6 边界测试集指标”与“全合法 INT8 输入空间边界”区分开：h=0.25 的 MAX≤1 LSB 只在原测试集上成立，段中点输入（-4.625、-7.125 恰落 h=0.25 段中点）的凸函数插值正偏在尾项累加后可达 1.03/1.29 LSB；h=0.125 因 INT8 可达值全落网格节点（t=0）消除该正偏。输出和也不是无条件≈1：N=255 knife-edge 构造的 247 个尾项同向进位使输出和达 {{v:reg_sumdev_max}} 偏差（Q0.8 round-half-up 固有上限，随机均值仅约 0.019）。

P99≤0.5 LSB（项目规格书 §7.3，0.5/256≈0.00195）是次要目标，**没有在所有 N 上闭合**。golden 扫描（`results/sweep_summary.md` 表 C，PLA h=0.125、iters=4）中，N=8 uniform 的 P99 约 0.97 LSB、N=64 uniform 约 0.51 LSB、N=128/256 约 0.47–0.49 LSB（明细见该表与 `limitations.md`，同一舍入口径）。小 N 时单个概率值大（量级 1/N），Q0.8 逐元素舍入的绝对误差随之增大，是量化底，h=0.125 也压不到 0.5 LSB 以下。验收口径以 MAX≤1 LSB 与并列感知 top-1=100% 为主，推荐工作点为 h=0.125、iters=4；P99 未全面达标如实披露。

online 路线（cfg_mode=3）的轨 2 参照是 **FP base-2 softmax**（不是 e 底），其误差、renorm 截断分析与“1/ln2 折进上游 INT8”的等效缩放实测单独列在 5.6 与 `results/online_eval.md`，不与本表的 e 底指标混算。

### 4.5 覆盖率

{{inc:results/regression_summary.md#3.}}

说明：h=0.5 的 32 段、其余各档的全部段以及 i-exp 的 24 个移位量全部命中；饱和事件数与 golden 预期逐帧一致；除零保护在**无掩码各组**触发 0 次（safe softmax 下不可达，见 2.4），其功能由倒数单元测试中的注入用例覆盖；掩码组（EN_MASK=1）的全屏蔽行触发保护 {{v:cov_prot_events_mask}} 次（acc=0→s_q=65536，输出全 0，属设计语义，见 5.8），共屏蔽 {{v:cov_mask_events}} 个元素、{{v:cov_allmask_frames}} 个全屏蔽行；NR 收敛断言为 −2s ≤ 2⁴⁰−s·r ≤ 2⁴⁰·2^(−2^iters)+2s，每帧检查一次，全部成立。

### 4.6 门级网表仿真

主设计布线后的功能网表（`syn/full/softmax_top_funcsim.v`）在 {{v:gate_loads}} 种负载下共 {{v:gate_frames}} 帧背靠背仿真，结果{{v:gate_ok}}，cycles/vector 与 RTL 相同（明细见 5.3 的 SAIF 功耗表，含 h=0.5 对照与验收点 h=0.25）。

## 5 结果与对比

### 5.1 综合与实现（Vivado 2019.2，xc7z020clg400-1，-1 速度等级）

流程：非工程模式、out-of-context（OOC）综合 → opt/place/phys_opt/route → 时序、资源、功耗报告（`scripts/synth.tcl`，日志与报告保留在 `syn/<变体>/`）。非时钟输入的建立时间与全部输出加 20% 周期的外部延迟预算（**该预算随周期联动**：5 ns→1.0 ns，3 ns→0.6 ns）。输入 delay 用显式 `get_ports` 列表写入 XDC，并在综合后遍历端口再施加一次：`remove_from_collection` 在本机 Vivado 2019.2 的 XDC 里会被整句丢弃，在 batch Tcl 里甚至不是合法命令（F5）。下表“输入delay缺失”为 0 的变体，建立时间才覆盖输入路径；标成 n/a 的是修复前产物。布线后时序按**输出边界、输入边界、片内 reg-to-reg 三个路径组分列报告**（`timing_paths_out2reg.rpt` / `timing_paths_in2reg.rpt` / `timing_paths_reg2reg.rpt`），片内 WNS 独立给出，不再把违例笼统归因于输出端口。

输入保持时间单独设了 `set_false_path -hold`，**这是一项 OOC 阶段豁免，不是板级/系统集成后的输入 hold 签核**。原因：OOC 里输入端口的发射时钟 source latency 为 0，捕获时钟却有约 1.7 ns 的插入延迟，短的端口到触发器路径会报出约 0.13 ns 的虚假 hold 违例（`logs/failures/F5_input_delay_xdc/hold_artifact/`）。集成到同一时钟树后，外部寄存器和本模块看到同一段时钟延迟，这个 skew 不存在；但系统级集成后必须在共享时钟树下重新签核 I/O hold/setup，不能据本 OOC 豁免宣称板级输入 hold 已验证。输出路径和内部路径的 hold 仍然检查。同理，`full` 在 5 ns 下最差路径若落在输出边界，其 WNS 含发射/捕获时钟插入延迟之差，属当前 OOC 接口约束模型的一部分，集成后偏斜会改变，不能仅凭 OOC 报告把该时钟延迟差断言为“虚假开销”。

{{inc:results/synth_summary.md}}

要点：

- 主设计 `full`（两条 exp 路线、4 档 h 全部运行时可配）：{{v:lut}} LUT（其中 {{v:lutram}} 个用作分布式 RAM）/ {{v:ff}} FF / {{v:dsp}} DSP48E1 / {{v:bram}} BRAM。5 ns 约束下 WNS={{v:wns}} ns、WHS={{v:whs}} ns，违例端点 {{v:fail_ep}} 个，片内 reg-to-reg WNS={{v:intwns_full}} ns。输入 delay 缺失为 0 且违例端点为 0 时，才称为完整接口时序收敛。
- **Fmax 口径（P0-2）**：外部延迟预算随周期变化，`1/(T−WNS)` 的折算混合了不同 io_delay 预算，**不能当作保证频率**。把约束逐步收紧探索 Fmax：4.0 ns（目标 250 MHz）构建当前为 {{v:p4p0_desc}}。{{v:p4p0_note}} 3.5 ns 与 3.0 ns 也不收敛：分别有 {{v:failep_p3p5}} / {{v:failep_p3p0}} 个建立违例端点，而顶层全部输出端口仅 31 位，故其中**非输出端点（片内 reg-to-reg 或输入到寄存器）至少 {{v:failnonout_p3p5}} / {{v:failnonout_p3p0}} 个**——违例不能简单归因于输出端口；这两档的片内 reg-to-reg WNS 为 {{v:intwns_p3p5}} / {{v:intwns_p3p0}} ns。**不再用这些违例值反推高频**。在输入 delay 已闭合且时序满足的变体里，当前 OOC 约束下已通过的最高实测频点为 **{{v:fmax_met}} MHz**（{{v:fmax_met_variant}}，{{v:fmax_met_period}} ns，WNS={{v:fmax_met_wns}} ns）。报告的工作频率即取该已通过的 200 MHz 规格目标。
- 项目规格书预估为 3–6k LUT、2–4k FF、3–6 DSP；实测远小于预估，主要因为归约不用树（2.3）、乘法器共享、OUT 遍重算而不加缓冲。
- 禁用 DSP 的两个变体只用于“纯 LUT 口径”的面积对比，它们在 5 ns 下**不满足时序**（共享乘法器的 4 级流水是按 DSP48 划分的），如实列出。
- 片内关键路径优化（P1-1/P1-2）：倒数单元 guard 高扇出复位路径与 online 累加器反馈路径的优化见 5.9 与各变体 `timing_paths_reg2reg.rpt`；优化保持 bit-exact，片内 WNS 以当次布线后报告为准（布局布线敏感，逐次重跑会有小幅波动）。

![图 5-1 主设计分模块资源与各综合变体整机资源对比（实现后）](figs/fig_resources.png)

### 5.2 cycles/vector 与吞吐

{{inc:results/regression_summary.md#4.}}

N=128、PLA、iters=4：{{v:cyc_pla_128}} 拍/向量，帧周期 {{v:per_pla_128}} 拍，200 MHz 下 {{v:us_vec_128}} µs/向量、{{v:melem_128}} Melem/s（{{v:elem_per_cycle}} 元素/拍）。小 N 时固定开销（倒数 {{v:s_recip_128}} 拍 + 流水延迟）占比高：N=8 为 {{v:cyc_pla_8}} 拍。

### 5.3 功耗与能效

{{inc:results/perf_energy.md}}

{{inc:results/power_saif.md}}

说明：（1）器件静态功耗 {{v:p_static}} W 占总功耗的大部分，这是 Zynq-7020 整片的静态功耗而不是本模块的，所以同时给出“仅动态”口径；（2）SAIF 标注（网表仿真翻转率，匹配 {{v:saif_match}} 个网络，置信度 High）与向量无关估算在主负载下接近：动态 {{v:saif_dyn_128}} W 对 {{v:p_dyn}} W；N=8 负载下动态功耗降到 {{v:saif_dyn_8}} W，因为多数周期在倒数阶段，exp 流水线空闲；（3）OOC 实现不含 I/O 缓冲，功耗不含 I/O，也不是上板实测；（4）`pla_n128` 是 h=0.5（仅对照），`pla_n128_h025` 是 h=0.25（动态 {{v:saif_h025_dyn}} W），**升级后的验收点 `pla_n128_h0125`（h=0.125）SAIF 动态功耗为 {{v:saif_h0125_dyn}} W、总功耗 {{v:saif_h0125_total}} W**，验收卡与能效表已对齐（P0-1/P0-3）。表中“SAIF 匹配”是 `read_saif` 的 Design nets matched，与 `report_power` 的网络统计不是同一个数。（5）online 的 SAIF 动态功耗为 {{v:on_saif_dyn}} W（匹配 {{v:on_saif_match}}），见 `results/power_saif_full_online.md`，其能效列已在 `perf_energy.md` 补齐。这些都是工具估算，不是上板实测。

### 5.4 设计空间：h / iters 扫描与 Pareto

golden 扫描（`scripts/run_sweep.py`）：每个 (N, 分布) 组合 {{v:sweep_trials}} 条向量（含 6 条边界），整数运算调用独立定点参考模型 golden 的函数并抽样逐向量核对。

{{inc:results/sweep_summary.md#A.}}

![图 5-2 误差—ROM 与误差—面积的 Pareto 图（iters=4，误差对全部 N 与分布取最坏）](figs/fig_pareto.png)

![图 5-3 整数 exp 近似的误差：(a) 全部 Q8.8 取值上的相对误差；(b) INT8 输入实际可达取值点上的绝对误差](figs/fig_exp_err.png)

结论一（分段数与验收点升级，P0-1）：h 每减半，MAX abs 下降约 2.4–3.3 倍。**验收工作点升级为 h=0.125**：其全局最坏 MAX 为 {{v:err_h0125_lsb}} LSB（{{v:ok_h0125}} ≤1/256，1 LSB 最坏值来自 1.0→255/256 的饱和），且因 INT8（S=1/8）全部可达值恰落网格节点（t=0）、PLA 退化为精确查表，该界对全合法 INT8 输入空间成立。原 h=0.25 的全局最坏（含对抗边界向量）为 {{v:err_h025_lsb}} LSB（{{v:ok_h025}}）——其在原随机+6 边界测试集上为 1.00 LSB，但段中点合法输入（-4.625、-7.125）的插值正偏累加后超 1 LSB（4.4 反例）；规格书默认 h=0.5 为 {{v:err_h05_lsb}} LSB（{{v:ok_h05}}）。面积几乎不随 h 变化：单路线综合 h=0.5/0.25/0.125 分别为 {{v:lut_h05}}/{{v:lut_h025}}/{{v:lut_h0125}} LUT（h=0.25→0.125 只多约 21 个 LUT）。原因是系数 ROM 本身很小（16–128 项），用 LUT 实现只占几十个 LUT；INT8 输入、S=1/8 时域内只有 129 个取值点，h=0.125 时 t 恒为 0（图 5-3(b) 中 h=0.125 的误差只剩系数舍入的 ±0.5 LSB@Q0.16）。**所以推荐/验收工作点是 h=0.125：以约 21 LUT 的极小代价消除 h=0.25 的段中点插值正偏，把 h=0.5 作为默认值并没有面积上的理由。**

结论二（i-exp vs PLA）：i-exp 的最坏误差 {{v:err_iexp_lsb}} LSB，略超 1 LSB（{{v:ok_iexp}}指标），P99 与 PLA h=0.25 相当。面积上 i-exp 单路线为 {{v:lut_iexp}} LUT / {{v:ff_iexp}} FF / {{v:dsp_iexp}} DSP，比 PLA h=0.25（{{v:lut_h025}} LUT / {{v:ff_h025}} FF / {{v:dsp_h025}} DSP）多 {{v:d_lut_iexp_vs_h025}} LUT、{{v:d_ff_iexp_vs_h025}} FF、少 1 个 DSP，流水更深（9 级对 6 级），每向量多 6 拍。禁用 DSP 的纯 LUT 口径下，PLA h=0.5 为 {{v:lut_nd_pla}} LUT，i-exp 为 {{v:lut_nd_iexp}} LUT，PLA 仍然更小。在这个输入位宽下，“无 ROM”并不划算：ROM 只有 2 Kbit 且被综合成几十个 LUT，而替代它的常数除法、平方和常数乘法更贵。图 5-2 的误差—面积前沿上只有 PLA 的点（i-exp 仅在“ROM 容量”这一轴上占优，不是全面占优）。

{{inc:results/sweep_summary.md#B.}}

![图 5-4 误差与 cycles/vector 随 NR 迭代次数的变化](figs/fig_iters.png)

结论三（NR 次数）：iters=4 与 5 的误差完全相同，说明 4 次已收敛到 Q0.24 的截断底；iters=3 时 h=0.25 的最坏误差升到 {{v:err_h025_it3_lsb}} LSB，每向量省 10 拍；iters=2 不可用（{{v:err_h025_it2_lsb}} LSB）。NR 次数不改变面积，只改变周期数。

RTL 关键点复核：用扫描的同一批向量过 RTL 仿真（9 种配置 × N∈{8,128} × 2 种分布，共 {{v:kp_groups}} 组），由 RTL 输出重算的误差指标与 golden {{v:kp_ok}}：

{{inc:results/sweep_summary.md#D.}}

![图 5-5 输出误差分布（N=128，attn 分布，iters=4）](figs/fig_err_hist.png)

**下游 PV 误差传播（P1-4）。** 逐元素 MAX≤1 LSB 与行和偏差会经 O=P·V 传播到真实注意力输出。`scripts/pv_eval.py` 用随机 V（N×64）实测：验收点 PLA h=0.125、N=128 attn 行的相对 L2 误差 {{v:pv_rel_l2}}、余弦相似度 {{v:pv_cos}}——常规行上量化误差被 V 的随机方向部分平均，PV 输出几乎不变；但极端 knife-edge 行（输出和 1.4961）的 PV 误差显著放大，说明“行和≈1”的常规口径不能外推到全部合法输入。明细（含 online base-2 与对抗行）见 `results/pv_eval.md`：

{{inc:results/pv_eval.md}}

### 5.5 三级对比：CPU 基线、已发表工作、本设计

CPU 基线（本机实测，单线程，批量约 2²⁰ 元素，多次取最小）：

{{inc:results/cpu_baseline.md}}

{{inc:results/compare.md#1.}}

![图 5-6 吞吐与每 op 能耗对比（N=128）](figs/fig_compare.png)

{{inc:results/compare.md#2.}}

口径与公平性说明：

- **CPU 吞吐**须同时看最快值与中位数：表中“最快 Melem/s”是当次 9 次重复的最小值，不是稳定规格。本批次 N=128 numpy FP32 最快 {{v:cpu_fp32_128}} Melem/s、中位 {{v:cpu_fp32_128_median}} Melem/s（定点复现最快 {{v:cpu_fixed_128}}、中位 {{v:cpu_fixed_128_median}}；golden 整数最快 {{v:cpu_int_128}}、中位 {{v:cpu_int_128_median}}）。机器状态不同时最快值可差到约 1.5 倍，故 {{v:ratio_vs_fp32}}× 这一吞吐比只对应本批次最快值，不能据此宣称架构性提速；min/median/max 全列于 `results/cpu_baseline.md`。**CPU 功耗没有实测**（无功率计），表中代入 Intel 标称处理器基础功耗 {{v:cpu_w}} W，仅作量级假设。单线程实际功耗低于该标称值，因此“每 op 能耗约为 CPU 的 1/{{v:e_ratio_tot}}”是**基于标称 PBP、偏向本设计的估计，不是实测能效比**；若按单核约 10 W 计，该比值缩小到约三分之一。CPU 定点对照已同步到 FPGA 验收工作点 h=0.125（P0-3，原为 h=0.5，步长不一致）。
- 与通用 FP32 softmax 相比，本设计单实例的吞吐只有其 {{v:ratio_vs_fp32}}×——**单个串行 PE 并不比一个 CPU 核快**，优势在面积与能耗（{{v:lut}} LUT、{{v:dsp}} DSP，{{v:nj_elem_tot}} nJ/元素（总功耗）或 {{v:nj_elem_dyn}} nJ/元素（仅动态））。与“定点复现”基线（同一算法在 CPU 上用 FP32 执行，Electronics 2025 采用的公平架构对照）相比为 {{v:ratio_vs_fixed}}×，与 golden 整数实现相比为 {{v:ratio_vs_int}}×。
- 已发表工作的数字直接引自项目规格书，工艺、位宽、功能范围各不相同，**不能直接比绝对值**：Electronics 2025 是 32 个 PE、含 LayerNorm、32 bit 通路、50 MHz，按 PE 数折算约 708 LUT、4 DSP 每 PE，与本设计单 PE 的 {{v:lut}} LUT、{{v:dsp}} DSP 同量级，而本设计含输入缓冲、输出 FIFO 与两条 exp 路线并工作在 200 MHz；ReHIT 的 1.34 GOPS/W 面向 FP16/32/64 的 0.78 ULP 精度，本设计 {{v:gopsw_tot_128}} GOPS/W（总功耗）/ {{v:gopsw_dyn_128}} GOPS/W（仅动态）对应的是 Q0.8 输出，op 的定义也不同（本报告按项目规格书 §8.2：每元素 4 个 op）；ITA 的 TOPS/W 是整个注意力加速器（含矩阵乘）的指标。
- 没有做 GPU 基线（本机无可用 GPU 环境）。

### 5.6 加分项：online 单 pass softmax（base-2，移位 renorm）

**原理。** online softmax（Milakov & Gimelshein）边扫描边维护 running max 与 running sum，遇到新 max 时把旧 sum 乘 2^(old−new)。本设计按 base-2 分解：Q8.8 的 x 拆成 hi=x[7:3]（整数部分）与 lo=x[2:0]，2^x = 2^hi · T[lo]，T[lo]=2^(lo/8) 用 Q1.20 的 8 项小表（共享模块 `softmax_exp2_lut`）；renorm 只是把累加器右移 (new_hi−old_hi) 位，不用乘法器。LOAD 遍同步完成输入缓冲与 max/sum 累加，省去独立的 MAX/EXP 遍；输出遍按最终 max 重算每项 term 再乘倒数。

**定点设计。** 累加器用 29 bit Q1.20 保护位（s20），把每项截断误差压到 Q0.16 的 1/16；帧末右移 4 位**截断**回 Q0.16（取 s20[28:4]，floor，不是舍入），避免逐次 renorm 截断的系统性偏低。最坏和（N=256、输入全为 7/8）超过 2²⁴，LOD 种子扩展到 k=9（倒数单元输入扩到 25 bit），回归含该范围的定向用例（all_frac7）。

**功能与精度。** online 组回归（N=8/64/128/256 × iters 2/3/4、升序/降序到达、all_frac7、奇数长度、与两遍路线逐帧混排）与 `model/golden_ext.py` 逐位一致。轨 2 以 **FP base-2 softmax** 为参照（不是 e 底；样本构成与最坏到达顺序见下表说明）：

{{inc:results/online_eval.md#A.}}

base-2 与 base-e 的函数差异如下（最大绝对差与使用口径见下表说明）：

{{inc:results/online_eval.md#B.}}

**等效缩放实测（P1-2）。** “base-2 等价于 softmax(x·ln2)”是实数域结论；用于自然底注意力时需把 1/ln2 折进上游 INT8 缩放（q'=clip(round(q/ln2),-128,127)）。该重量化引入 INT8 舍入与饱和截断，实测对自然底 FP softmax 的误差如下（attn 分布饱和比例 {{v:on_equiv_sat_attn}}、uniform INT8 达 {{v:on_equiv_sat_uni}}，N=128 attn 最坏 {{v:on_equiv_attn_lsb}} LSB）：

{{inc:results/online_eval.md#C.}}

**周期与资源（实测）。**

| 指标 | 两遍 PLA（full） | online（full_online，EN_ONLINE=1） |
|---|---|---|
| N=128 cycles/vector | {{v:cyc_pla_128}} | {{v:cyc_on_128}} |
| N=128 帧周期（背靠背） | {{v:per_pla_128}} | {{v:per_on_128}}（缩短 {{v:on_save_128}}，吞吐 {{v:on_gain_128}}×） |
| N=8/64/256 帧周期 | {{v:per_pla_8}} / {{v:per_pla_64}} / {{v:per_pla_256}} | {{v:per_on_8}} / {{v:per_on_64}} / {{v:per_on_256}} |
| LUT / FF / DSP | {{v:lut}} / {{v:ff}} / {{v:dsp}} | {{v:on_lut}} / {{v:on_ff}} / {{v:on_dsp}}（增量 {{v:d_on_lut}} / {{v:d_on_ff}} / {{v:d_on_dsp}}） |
| WNS @5 ns | {{v:wns}} ns | {{v:on_wns}} ns（{{v:on_met}}） |
| 总功耗 / 动态（向量无关估算） | {{v:p_total}} / {{v:p_dyn}} W | {{v:on_p_total}} / {{v:on_p_dyn}} W |

online 帧周期约 2N+56：LOAD 遍 N 拍（累加与输入重叠）+ 输出遍 N 拍 + 倒数 {{v:s_recip_128}} 拍与流水充排。N=128 时 {{v:on_melem_128}} Melem/s、{{v:on_us_128}} µs/vector、{{v:on_pj_tot_128}} pJ/op、{{v:on_gopsw_tot_128}} GOPS/W（总功耗口径）；仅动态口径 {{v:on_pj_dyn_128}} pJ/op、{{v:on_gopsw_dyn_128}} GOPS/W。向量无关估算见上表；同网表 SAIF（online_n128）动态 {{v:on_saif_dyn}} W，匹配 {{v:on_saif_match}}。EN_ONLINE=0 的默认构建不含该路径，4.3 的 n8/n64/n128/n256/misc/var_* 各组证实与 MVP 逐位一致。

**与已发表单 pass 路线对照。** Softermax（7 nm）与 TEA-S（90 nm）均以 base-2 + online 实现单 pass；本设计在 FPGA 上以 INT8/Q0.8 精度验证同一思路：帧周期从 3N+67 降到 2N+56，面积增量仅 {{v:d_on_lut}} LUT / {{v:d_on_ff}} FF——共享乘法器与倒数单元完全复用，新增的只是累加器、8 项小表与控制。工艺/位宽/PE 数差异同 5.5 的口径说明，不直接比绝对值。

### 5.7 小结与局限

本设计在 200 MHz、{{v:lut}} LUT + {{v:dsp}} DSP 的规模上实现了与定点 golden 逐位一致的 Softmax；验收点 h=0.125、iters=4 时输出误差 ≤1 LSB、并列感知 top-1 不变。局限：（1）吞吐受 8 bit 串行接口与多遍结构限制，N=128 时为 {{v:elem_per_cycle}} 元素/拍；单 pass 结构已在加分项 5.6 实现（帧周期缩短 {{v:on_save_128}}），尾数种子倒数（5.9）进一步把小 N 延迟降低 {{v:seed_n8_save_it2}}（iters=2）；（2）小 N 时倒数的 {{v:s_recip_128}} 拍固定开销占比高；（3）默认通路的输出和不严格为 1，极端合法输入下可达 1.4961；余数吸收只在未被饱和截断时能使输出和为 1，实测比例 82–100%（见 6.5）；（4）严格 argmax 在 N=256 近并列输入下会偏移（Q0.8 固有），验收采用并列感知 top-1；（5）功耗来自工具估算（含 SAIF 标注），没有上板实测。

### 5.8 可选扩展：Attention Mask 完整数据通路（P1-3）

**动机与语义。** 注意力掩码不能仅靠输入 `-128` 替代：有效分数同样偏低时仍会被分配非零概率。本扩展（`EN_MASK=1` 构建，默认 `EN_MASK=0` 与主设计逐位一致、资源不变）补齐完整数据通路语义：

1. 新增 1-bit `s_axis_tuser`（1=有效，0=屏蔽）；`softmax_in_buf` 由 8 bit 扩为 9 bit 存储 `{mask, x}`；
2. `softmax_max`、累加器与 `softmax_online_acc` 仅在 `mask=1` 时更新（running max/sum/renorm 只由有效元素驱动）；“首元素”标志取**首个有效拍**（`~any_valid`），屏蔽的首拍不会锁存 max；
3. 新增 1-bit `any_valid` 标志显式定义全屏蔽行行为：`any_valid=0` 时 acc=0，倒数单元除零保护取 s_q=65536（prot=1），输出端强制全 0；被屏蔽项的 e_q 恒 0，输出强制 0。帧周期与正常行相同（不跳过倒数，保持 FSM 与 cycles 口径一致）。

**验证。** 独立 golden `model/golden_mask.py` 把有效子序列交给 `golden_model`/`golden_ext` 计算再散射回原长度（屏蔽位 0），与 RTL 逐位一致。回归组 `mask`（EN_MASK=1、EN_ONLINE=1）覆盖：全有效（须等于无掩码 golden）、随机掩码（密度 0.2/0.5/0.9）、首/尾屏蔽、因果式后缀屏蔽、交替屏蔽、单有效元素、全屏蔽、边界与对抗向量加掩码、奇数长度（含 236/255）全屏蔽。共屏蔽 {{v:cov_mask_events}} 个元素、{{v:cov_allmask_frames}} 个全屏蔽行，全屏蔽行触发除零保护 {{v:cov_prot_events_mask}} 次（设计语义）。轨 2 以“有效元素 softmax、屏蔽元素 0”的浮点掩码 softmax 为参照：

{{inc:results/regression_summary.md#7.}}

**资源与时序（实测）。** `full_mask` 变体：{{v:mask_lut}} LUT / {{v:mask_ff}} FF / {{v:mask_dsp}} DSP，相对主设计增量 {{v:d_mask_lut}} LUT / {{v:d_mask_ff}} FF（9 bit 输入缓冲与掩码门控），5 ns 约束 WNS={{v:mask_wns}} ns、片内 reg-to-reg WNS={{v:mask_intwns}} ns（{{v:mask_met}}）。

### 5.9 可选扩展：尾数种子倒数 SEED_LUT 与片内关键路径优化（P1-4 / P1-1 / P1-2）

**SEED_LUT 倒数（P1-4）。** 主设计倒数用 LOD 种子 r0=2^(24−k)，需 iters=4（42 拍）才收敛到 ≤1 LSB。可选 `SEED_LUT=1` 在 `softmax_recip` 内增加 64 项归一化尾数种子表（`rtl/softmax_seed_rom.v`，由 `model/gen_seed_rom.py` 生成、`model/golden_seed.py` 为独立参照）：把 s_q 归一化到 m∈(0.5,1]，查表得接近 2^24/m 的种子（上边缘 floor 保证 s_q·r0≤2^40，NR 的 δ≥0），种子相对误差 ≤1/64，故 **iters=1~2（12~22 拍）即达 ≤1 LSB**。默认 `SEED_LUT=0` 行为与主设计逐位一致。

- 精度（RTL 轨 2，独立 golden_seed 参照，h=0.125）：iters=1 最坏 {{v:seed_err_it1_lsb}} LSB、iters=2 最坏 {{v:seed_err_it2_lsb}} LSB，并列感知 top-1 均 100%：

{{inc:results/regression_summary.md#6.}}
- 延迟：N=8 PLA 由 iters=4 的 {{v:seed_cyc_pla_8_it4}} 拍降到 iters=2 的 {{v:seed_cyc_pla_8_it2}} 拍（−{{v:seed_n8_save_it2}}）、iters=1 的 {{v:seed_cyc_pla_8_it1}} 拍（−{{v:seed_n8_save_it1}}）；N=128 PLA iters=2 为 {{v:seed_cyc_pla_128_it2}} 拍。online N=128 帧周期 iters=2 为 {{v:seed_per_on_128_it2}} 拍（{{v:seed_on_melem_it2}} Melem/s）、iters=1 为 {{v:seed_per_on_128_it1}} 拍（{{v:seed_on_melem_it1}} Melem/s，逼近/反超 90 Melem/s）。
- 资源：`full_seed` {{v:seed_lut}} LUT / {{v:seed_ff}} FF / {{v:seed_dsp}} DSP（增量 {{v:d_seed_lut}} LUT，种子表+归一化索引），WNS={{v:seed_wns}} ns（{{v:seed_met}}）；`full_online_seed` {{v:onseed_lut}} LUT / {{v:onseed_ff}} FF，WNS={{v:onseed_wns}} ns（{{v:onseed_met}}）。**实现要点**：尾数索引在 LOD 同一 casez 内并行算出（不额外加桶形移位级），种子表向下取整到 512 的倍数使 `rm0=(seed-1)>>k` 成为纯移位（省掉 24 bit 减法器），并把种子 ROM 约束为分布式 LUTRAM（`rom_style="distributed"`）而非 BRAM——否则 Vivado 把注册索引推断成 BRAM 地址寄存器，地址建立时间使片内路径违例。这些是保持 bit-exact 前提下的纯映射/编码优化。

**片内关键路径优化（P1-1/P1-2）。** 倒数单元 guard=(acc[24:16]==0) 原被综合到 16+ 个 FDRE 的高扇出同步复位脚 R（绕线占约 70%）；对 guard 施加 `max_fanout` 限制以复制驱动、缩短绕线，并对 s_q 标注 `direct_reset`。online 累加器把 ds≥29 在 Stage B 预解码为清零标志，收窄 Stage C 桶形右移的无关项；曾实现“低 21 位进位 + 高 8 位并行增量 + 进位选择 mux”的分裂加法器，但实测在本器件上更差（末端 mux 的绕线延迟超过缩短进位链的收益），故保留单级 29 bit 移位+加法。两项优化均保持 bit-exact 与周期不变；片内 reg-to-reg WNS 以各变体布线后报告为准（full {{v:intwns_full}} ns、full_online {{v:intwns_on}} ns、pla_h0p25 {{v:intwns_h025}} ns、iexp {{v:intwns_iexp}} ns），布局布线敏感、逐次重跑有小幅波动。

## 6 失败记录、AI 使用声明、贡献与复现

### 6.1 真实失败记录（均发生在本次开发中，日志保留在 `logs/failures/`）

**F1 时序违例（综合/实现）。**

| 字段 | 内容 |
|---|---|
| 现象 | 第 1 版 RTL 功能回归通过后首次实现：5 ns 约束下 WNS={{v:f1_wns}} ns，{{v:f1_ep}} 个端点违例（折算 {{v:f1_fmax}} MHz）；资源 {{v:f1_lut}} LUT / {{v:f1_ff}} FF / {{v:f1_dsp}} DSP |
| 定位 | 用 `scripts/timing_probe.tcl` 按端点归类最差路径：① i-exp 的“92·sq+常数”一级里串了多条进位链（{{v:f1_levels}} 级逻辑，数据路径 {{v:f1_delay}} ns）；② i-exp 的 9×9 平方器一级 5.19 ns；③ requant 的 19 bit 舍入加法 + 溢出判定 4.35 ns；④ 模块级 `use_dsp="yes"` 把 PLA 的 13 bit 减法和乘法器外的 50 bit 修正加法都塞进了 DSP48（共 6 个 DSP，DSP 级联路径裕量仅 0.03 ns） |
| 修复 | i-exp 由 6 级改为 9 级（基 4 恢复除法、平方拆部分积、常数乘拆两级、移位拆粗细）；乘法器改为 rm=r−1 加 C 端口的结构，舍入并入 DSP，requant 只剩饱和；去掉模块级 use_dsp；sub_clamp 并行算两个差；LOD 去掉减法器；计数比较改为寄存标志 |
| 回归 | 修改后单元测试与全量回归重新通过（bit-exact）。时序：第 2 版 WNS={{v:v2_wns}} ns（{{v:dsp}} 个 DSP）；第 3 版修掉 LOD 路径后 WNS 反而降到 {{v:v3_wns}} ns——综合器把倒数单元的 rm 寄存器吸收进 DSP 的输入寄存器，形成“乘积→加法器→DSP 输入”的新关键路径；给 rm 与 PLA 的 ROM 输出寄存器加 `keep` 后第 4 版 WNS={{v:v4_wns}} ns，并在当时的 4.0 ns 构建下收敛。当前批次的 4.0 ns 结果以 5.1 为准（{{v:p4p0_desc}}）；历史违例与“0 ps 违例”属旧批次，不计入本批结论 |
| 证据 | `logs/failures/F1_timing_violation_v1/`（违例报告、路径清单、第 1 版 RTL）；`logs/syn_history/`（各版 summary） |

**F2 工具错误（Vivado 并行启动）。** 现象：一次并行启动 3 个 Vivado 进程（同时还有 5 个 xsim 在跑）时，其中一个在 35 s 后以 `couldn't read file ".../unimacro_verilog.tcl"` 报 Synthesis failed。定位：日志显示错误发生在读取 Vivado 安装目录下的公共 Tcl 文件，另外两个同时启动的进程正常，属于并发启动时的文件访问竞争，与设计无关。修复：`run_synth.py` 把各进程的启动错开 25 s，失败自动重试一次并保留首次失败日志。回归：该变体（pla_h0p25）重跑通过（WNS={{v:wns_h025}} ns）。证据：`logs/failures/F2_vivado_parallel_start/`。

**F3 工具使用问题（xsim）。** ① 通过 .bat 包装调用 `xsim -testplusarg STIM=文件` 报 “Expected a switch but found e”：cmd.exe 把 `=` 当作参数分隔符，参数被拆开；修复为给含 `=` 的参数加引号（`scripts/common.py`）。② `$dumpfile(reg变量)` 生成了名为 `dcv` 的文件（字符串被截断并反序），改用字面量文件名。③ SAIF 功耗脚本里多写了一条不带对象的 `report_switching_activity`，导致 report_power 没有执行，删掉后重跑得到功耗。证据：`logs/failures/F0_*`、`F3_*`、`F4_*`。

**F5 输入 delay 约束未生效（评审复查发现，已修复）。** 现象：`scripts/synth.tcl` 把 `remove_from_collection` 写进 XDC。Vivado 2019.2 报 `CRITICAL WARNING [Designutils 20-1307]`，整句 `set_input_delay` 被丢弃。`syn/full/timing_route.rpt` 曾显示 29 个输入端口没有 input delay，输出 delay 为 0 缺失。当时的 WNS=+0.809 ns（full）与 +0.326 ns（full_online）只覆盖内部与输出路径，不能称为完整接口时序收敛。定位：对照 `constraints.xdc` 与 `vivado.log`。本机 batch Tcl 里这个命令同样不存在（`invalid command name`），故不能改到脚本里继续用。修复：XDC 用显式 `get_ports` 列表写输入建立时间（周期的 20%）和输出延迟，综合后再遍历 `[all_inputs]` 补施加；输入 hold 设 `set_false_path`，豁免 OOC 虚拟时钟 0 源延迟对片内约 1.7 ns 时钟插入延迟造成的虚假 hold 违例（见 5.1）。**该豁免仅适用于 OOC 阶段，不等价于板级/系统集成后的输入 hold 签核**；集成到共享时钟树后须重新签核 I/O hold/setup。实现后 `check_timing` 要求 `no input delay` 为 0，否则脚本以非零码退出。证据：`logs/failures/F5_input_delay_xdc/`。修复后的 WNS、资源与“输入delay缺失”以 5.1 的当次 `syn/full`、`syn/full_online` 为准，不沿用修复前的 +0.809 ns。

**没有发生的失败。** RTL 功能在首次仿真即与 golden 逐位一致（单元穷举与顶层回归均一次通过），开发过程中没有出现功能 bug，所以这里不编造功能类失败记录。验收指标上的偏差（规格默认 h=0.5 达不到 1 LSB、i-exp 略超 1 LSB、P99 未在所有 N 上 ≤0.5 LSB）是算法层面的事实，已在摘要与 5.4 如实报告。

### 6.2 AI 使用声明（课程注(9)）

本项目在作者给定的任务书（项目规格书 + 验收清单）下，使用 AI 编程智能体 **Devin（底层模型 Claude Fable 5.2 Max）** 完成了大部分实现工作，范围如实声明如下：

| 用途 | AI 做了什么 | 人工复核方式 | 风险 |
|---|---|---|---|
| RTL | 生成全部 RTL（不止骨架）：模块划分、流水划分、定点细节及时序修复方案 | 作者审查代码与本报告；功能由与独立定点参考模型 golden 的逐位比对保证，不依赖 AI 的自述 | 复位/时序/边界条件错误 |
| 验证 | 生成 TB、激励/期望生成脚本、回归与汇总脚本 | 期望值全部来自未改动的独立定点参考模型 golden；TB 内比对之外另有 Python 独立复核与门级网表仿真 | 覆盖不足、TB 与 DUT 同错 |
| EDA 流程 | 编写并批处理运行 xsim / Vivado 脚本，分析时序报告 | 全部日志、报告保留在 `sim/`、`syn/`、`logs/`，可复查、可重跑 | 误读报告 |
| 数据与图表 | 编写扫描、基线、作图脚本 | 报告中的数字由脚本从结果文件填入（`scripts/build_report.py`），不手抄 | 编造数据（禁止） |
| 文字 | 起草本报告 | 作者逐节审阅并对内容负责 | 表述不准确 |

项目后续经历四个接续阶段，范围同样如实声明：

- **Devin（Gemini 4 Hydrogen XHigh）**：P0 收尾（README、md2docx 渲染修复、资源图嵌入）、online 加分项补丁的应用与快速回归验证；因 Devin 账户周额度耗尽中断。
- **OpenCode（Qwen4 Max Preview）**：全量回归、full_online 综合、online_eval 误差评估、报告集成（摘要、3.3、4.4、5.6、6.2、6.5）与最终 run_all 验收。
- **OpenCode（Grok 4.7）**：评审修订——F5 输入约束修复、验收配置卡、P99/float64 口径、脚本门禁与哈希、SAIF 纳入 run_all、扫描表重刷、README 与报告口径对齐。复核方式为对照 `syn/*/summary.txt` 与 `results/`；风险是旧批次数字混入，已用完整 run_all 消除。不新编数据。
- **OpenCode（Qwen4 Max）**：第三方验收对照修订（本批）——P0-1 验收点升级 h=0.125、4 类对抗边界向量纳入定向回归、top-1 收紧为并列感知口径、最坏行和披露；P0-2 布线后 reg-to-reg/in2reg/out2reg 分路径组报告与 Fmax 折算口径修正、OOC hold 豁免说明；P0-3 §5.6 截断勘误、SAIF 能效列补齐、CPU 对照步长同步 h=0.125；P0-4 内部称谓与交接口吻清理、§6.5 结构重排；P1-1/P1-2 片内关键路径优化（保持 bit-exact）；P1-3 Attention Mask 完整数据通路（EN_MASK，独立 golden_mask）；P1-4 尾数种子倒数 SEED_LUT（独立 golden_seed）与下游 PV 误差评估。新增 RTL/模型/脚本均经全量回归与综合复跑验证，报告数字仍由脚本从实测结果生成。复核方式为对照 `syn/*/summary.txt`、`results/` 与逐位回归；风险是布局布线敏感导致片内 WNS 波动，已如实以当次布线后报告为准。

online 路线的 RTL、扩展 golden 与补丁脚本由第一阶段 Devin（Claude Fable 5.2 Max）起草，接续阶段审查后应用并验证。所有阶段均遵循同一原则：报告数字由脚本从实测结果文件生成，不手抄、不编造。

所有数据均来自本机实际的工具运行；引自文献的数字都标明了出处与核对程度；没有实测的量（CPU 功耗、上板功耗、GPU 基线）都明确写成“标称/估算/未做”。

### 6.3 贡献说明（课程注(7)）

本项目为小组完成，共 4 人（名单见封面）。AI 生成了全部 RTL 与大部分脚本（见 6.2）。课程注(7) 要求注明每位组员的具体贡献，下表由组员在提交前如实填写（姓名、学号、贡献统一维护在 `report/members.json`）；AI 生成的模块不计为手写贡献：

| 序号 | 姓名 | 学号 | 具体贡献（提交前填写） |
|---|---|---|---|
| 1 | {{v:m1_name}} | {{v:m1_sid}} | {{v:m1_contrib}} |
| 2 | {{v:m2_name}} | {{v:m2_sid}} | {{v:m2_contrib}} |
| 3 | {{v:m3_name}} | {{v:m3_sid}} | {{v:m3_contrib}} |
| 4 | {{v:m4_name}} | {{v:m4_sid}} | {{v:m4_contrib}} |

小组共同审查并确认的口径与取舍（集体结论，供答辩讲解）：

- 选题与范围：题 13 Softmax 单算子，不做完整 Attention，RMSNorm 明确不做；Attention Mask 与尾数种子倒数为可选扩展（5.8/5.9）。
- 验收口径：与未改动的独立定点参考模型 golden 逐位比对；推荐/验收工作点定为 PLA **h=0.125**、iters=4（P0-1 升级，消除 h=0.25 段中点插值正偏），而不是项目规格书默认的 h=0.5；200 MHz；top-1 采用并列感知口径；online 的误差对 FP base-2 评估，不与 e 底混算。
- 审查过并保留的取舍：流式归约代替字面归约树（what-if 数据）、共享乘法器与 rm=r−1、OUT 遍重算；未达标配置不表述为达标、工具估算功耗不表述为上板实测。
- 小组拍板的具体决策：验收工作点用 h=0.125；F5 的输入 hold 以 OOC `false_path` 豁免（仅 OOC 阶段，系统级须重新签核），不改 RTL 去修虚假违例；h=0.5 的 SAIF 仅作对照、不作推荐配置能效；P99 未闭合如实披露而不改 golden；误差参照注明 float64；脚本 fail-fast 并生成哈希，不接受假 PASS。
- 小组审查过的实验：what-if 归约树综合（2304/4846 LUT vs 整机约 700 LUT）、h/iters Pareto 扫描（含对抗边界向量）、online 帧周期 452→313 拍、SEED_LUT 倒数 42→12/22 拍、F1 四版时序演进、F5 约束修复前后对比、下游 PV 误差传播。
- 全体组员对提交内容负责。答辩时需要能讲清上述取舍、F1 时序修复、F5 输入约束与 OOC 边界、精度反例与并列感知 top-1 口径，并能运行 `run_regression.bat`。

### 6.4 复现说明

环境：Windows，Python 3（numpy、matplotlib、python-docx），Vivado 2019.2（含 xsim；路径可用环境变量 `VIVADO_BIN` 指定）。在 `softmax_proj/` 下：

```
run_regression.bat          仿真回归（单元 + 顶层全配置）+ 误差/覆盖率/cycles 汇总，约 15 分钟
run_synth.bat --all         全部综合变体（主设计、单路线、禁用 DSP、Fmax 探索）
run_sweep.bat               h/iters 扫描表 + RTL 关键点复核 + Pareto 图
python scripts/run_all.py   依次执行以上三步 + 门级功耗 + CPU 基线 + 作图 + 生成报告
```

各步骤输出：`results/*.md|csv|json`（汇总表）、`report/figs/*.png`、`syn/<变体>/`（Vivado 日志与报告）、`sim/<组>/sim.log`。`results/regression_hashes.txt` 由 `run_regression.py` 在回归结束时自动生成；其中 `sim.log` 含时间戳，重跑后哈希会变，`stim.txt` / `rtl_out.txt` 在种子不变时应保持不变。随机种子固定，回归结果可逐位复现；综合结果在同一工具版本下可复现。目录与文件清单见 `README.md`。

### 6.5 遗留问题与未完成项

前提：RTL 与未改动 golden 逐位一致是本工程红线。下列精度指标是 golden 算法 + Q0.8 量化的固有属性，**不是 RTL 缺陷**；改 RTL 去消除它们会破坏 bit-exact。因此用“验收口径 / 根因定位 / 可验证下游修正”来解决，而非改动数据通路。逐条根因数据、对抗边界向量对比与余数吸收修正验证见**附录 B**（`results/limitations.md`，脚本 `scripts/analyze_limitations.py`，已纳入 run_all）；下游 PV 误差传播见 5.4 与 `results/pv_eval.md`。

**已解决 / 已定位：**

- **h=0.5 / h=0.25 不达标 → 验收点升级为 h=0.125（P0-1）。** h=0.125、iters=4 在全部合法 INT8 输入上 MAX≤1.00 LSB（t=0 精确查表消除插值正偏）；h=0.25 在段中点对抗输入上达 1.03/1.29 LSB、h=0.5 最坏约 2.4 LSB，均不再作验收配置（见验收配置卡、4.4、5.4 与附录 B 表 B）。TB 复位默认已为 `cfg_h=3`，激励仍逐帧写 h，回归覆盖不变。
- **top-1 口径收紧为并列感知（P0-1）。** N=256 近并列输入下 Q0.8 全行折叠为同一编码，严格 argmax 索引会偏移；验收采用“最大输入位于输出并列最大值集合内”的并列感知 top-1=100%，严格口径最低值如实披露（4.4、附录 B）。
- **P99≤0.5 LSB 在 N=8/64 未闭合 → 根因已定位，属次要目标。** 小 N 时单个概率值大（量级 1/N），Q0.8 逐元素舍入的绝对误差随之增大，是量化底（h=0.125 也压不到 0.5 LSB 以下）。N=128/256 的全局 P99 已 ≤0.5 LSB。主验收口径 MAX≤1 LSB 与并列感知 top-1=100% 已满足；P99 为项目规格书 §7.3 次要目标，如实披露（见 4.4）。
- **输出和不严格归一 → 已提供并验证下游修正，但不能写成永远严格为 1。** 极端 knife-edge 合法输入下输出和可达 1.4961（Q0.8 round-half-up 固有上限）。“最大元素吸收余数”后处理 `out[argmax(out)] += 256 − sum(out)` 在未被饱和截断时可使输出和为 1，实测严格归一比例 82–100%、严格 top-1 保持率 96–100%（附录 B 表 C）。默认 bit-exact 通路保持并列感知 top-1=100% 不变；需严格归一的下游按此式启用并自行接受取舍；若同时要严格归一与保严格 top-1，需更高输出位宽（超出本题 Q0.8 范围）。

**范围外 / 未做（非缺陷）：**

- 未做上板测试（需硬件）；GPU 基线（本机无可用 GPU）；ASIC 综合（base×1.4 不要求）。功耗为 Vivado 估算值，验收点 h=0.125 与 online 均已有 SAIF（见 5.3、5.6），h=0.5/h=0.25 负载仅作对照。OOC 输入 hold 为阶段豁免，系统级集成后须重新签核（5.1、6.1 F5）。

**未完成（保留）：**

- 加分项 **RMSNorm 复用（cfg_mode=2）** 未实现：需要新的定点 golden（rsqrt 的 LOD+NR 定点化）与单独的误差论证，留作后续工作。online 单 pass（5.6）、Attention Mask（5.8）、尾数种子倒数（5.9）已完成。
- 封面 4 位组员的姓名与 11 位学号、以及 6.3 的每人具体贡献需在提交前填写：编辑 `report/members.json`（每项含 `name` / `sid` / `contrib`），再运行 `python scripts/build_report.py` 重建。学号须为 11 位数字，脚本会校验。

## 参考文献

1. R. Kim, D. Lee, et al., “Hardware Accelerator for Approximation-Based Softmax and Layer Normalization in Transformers,” Electronics, 14(12):2337, 2025. doi:10.3390/electronics14122337
2. S. Kim, A. Gholami, Z. Yao, et al., “I-BERT: Integer-only BERT Quantization,” ICML 2021. arXiv:2101.01321
3. J. R. Stevens, et al., “Softermax: Hardware/Software Co-Design of an Efficient Softmax for Transformers,” DAC 2021. arXiv:2103.09301
4. Z. Mei, H. Dong, et al., “TEA-S: A Tiny and Efficient Architecture for PLAC-Based Softmax in Transformers,” IEEE TCAS-II, 70(9), 2023. doi:10.1109/TCSII.2023.3265710
5. G. İslamoğlu, et al., “ITA: An Energy-Efficient Attention and Softmax Accelerator for Quantized Transformers,” ISLPED 2023. arXiv:2307.03493
6. M. Milakov, N. Gimelshein, “Online normalizer calculation for softmax,” arXiv:1805.02867, 2018.
7. “ReHIT: Reconfigurable High-Radix Iterative-Taylor Architecture for Ultraprecise Logarithm/Exponential Functions in FPGA-Based Softmax Accelerators,” IEEE TVLSI, 2025. doi:10.1109/tvlsi.2025.3566433
8. Y. Kang, D. Wang, et al., “Hardware-Oriented Approximations of Softmax and RMSNorm for Efficient Transformer Inference,” Micromachines, 17(1):84, 2026. doi:10.3390/mi17010084
9. W. Li, D. Lyu, et al., “Hardware-oriented algorithms for softmax and layer normalization of large language models,” Science China Information Sciences, 67:200404, 2024. doi:10.1007/s11432-024-4137-4
10. “FPGA Implementation and Analysis on Parallel and Pipeline Approximate Softmax for Transformer,” IEEE APCCAS 2025. doi:10.1109/apccas67402.2025.11377242
11. K. Chen, Y. Gao, et al., “Approximate Softmax Functions for Energy-Efficient Deep Neural Networks,” IEEE TVLSI, 31(1), 2023. doi:10.1109/TVLSI.2022.3224011
12. K. Alexandridis, et al., “MIVE: A Minimalist Integer Vector Engine for Softmax LayerNorm and RMSNorm Acceleration,” arXiv:2606.17781, 2026.
13. I. Vasyltsov, W. Chang, “Efficient Softmax Approximation for Deep Neural Networks with Attention Mechanism,” arXiv:2111.10770, 2021.
14. A. Leiva-Valverde, et al., “A Quantitative Evaluation of Approximate Softmax Functions for Deep Neural Networks,” arXiv:2501.13379, 2025.
15. R. Wang, G. İslamoğlu, A. Belano, et al., “VEXP: A Low-Cost RISC-V ISA Extension for Accelerated Softmax Computation in Transformers,” arXiv:2504.11227, 2025.
16. 课程项目规格书：《题 13 大模型相关算法典型算子加速电路关键模块·项目规格书》v1.0（附独立定点参考模型 `model/golden_model.py` 与参考链接检索记录），2026-12-01。

## 附录 A 各 N 与分布下的 golden 扫描明细（iters=4）

{{inc:results/sweep_summary.md#C.}}

## 附录 B 遗留精度指标根因与对抗边界向量明细

本附录由 `scripts/analyze_limitations.py` 自动生成（`results/limitations.md`），含 h 工作点对比、4 类对抗边界向量逐条数据、P99 根因与输出和余数吸收修正验证，是 6.5 结论的证据。

{{inc:results/limitations.md}}
