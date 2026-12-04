# Softmax Accelerator · INT8 定点 Softmax 加速器（FPGA）

面向 Transformer 注意力的 **Softmax 单算子加速电路**：《先进数字集成电路设计》课程作业题 13（大模型典型算子加速，base×1.4）的完整交付 —— RTL、bit-exact 验证、Vivado 综合/实现/功耗、设计空间扫描、基线对比与中文设计报告。

## 特性

- **接口/格式**：AXI4-Stream，INT8 输入（S=1/8），N=1..256 运行时可配，Q0.8 输出，safe softmax
- **三条 exp/归一化路线**（运行时 `cfg_mode` 切换）：
  - PLA 分段线性（h∈{1, 0.5, 0.25, 0.125}，系数 ROM）；**验收工作点 h=0.125**（INT8 可达值全落网格节点，消除插值正偏）
  - I-BERT i-exp 整数多项式（无 ROM）
  - **online 单 pass base-2**（加分项，移位 renorm，`EN_ONLINE=1` 构建）
- **倒数**：LOD 种子 + Newton–Raphson（iters 可配），与 requant 共享一个流水乘法器；可选 `SEED_LUT=1` 尾数种子表把 NR 降到 1~2 轮（12~22 拍）
- **可选扩展**：`EN_MASK=1` Attention Mask 完整数据通路（`s_axis_tuser`，全屏蔽行输出全 0）
- **验证**：与独立定点 golden **逐位一致**，含边界/协议异常/任意长度/4 类对抗边界向量/掩码/种子倒数/门级网表仿真；top-1 采用并列感知口径

## 关键结果（xc7z020clg400-1，Vivado 2019.2，工具实测与综合估算）

| 指标 | 两遍主设计 | online 单 pass |
|---|---|---|
| 时序 @200 MHz | MET，WNS +0.682 ns，WHS +0.076 ns，输入 delay 缺失 0 | MET，WNS +0.166 ns，WHS +0.076 ns，输入 delay 缺失 0 |
| 资源 | 696 LUT / 613 FF / 3 DSP | 919 LUT / 716 FF / 3 DSP |
| N=128 帧周期 | 452 拍（2.26 µs） | **311 拍（1.56 µs，−31.2%）** |
| N=128 吞吐 | 56.6 Melem/s | **82.3 Melem/s（1.45×）** |
| 能耗（动态，向量无关） | 97 pJ/op | **76 pJ/op** |
| 能效（动态，向量无关） | 10.3 GOPS/W | **13.2 GOPS/W** |
| 能耗（动态，SAIF） | 97 pJ/op（验收点 h=0.125，0.022 W） | **73 pJ/op**（0.024 W） |
| 能效（动态，SAIF） | 10.3 GOPS/W | **13.7 GOPS/W** |
| 精度（vs FP 参照） | MAX 1.00 LSB @h=0.125，并列感知 top-1 100% | MAX 1.00 LSB（vs FP base-2），并列感知 top-1 100% |

功耗为 Vivado 估算（含布线后网表 SAIF 活动率标注），无上板实测；CPU 对比按标称功耗估算，口径见报告 §5.5。验收工作点为 PLA h=0.125、iters=4（P0-1 升级，消除 h=0.25 段中点插值正偏）；时序为 OOC 口径，输入 hold 豁免仅适用于 OOC 阶段（报告 §5.1）。可选扩展：Attention Mask（`full_mask`，698 LUT，WNS +0.727 ns）、尾数种子倒数 SEED_LUT（`full_seed` 810 LUT WNS +0.645 ns；`full_online_seed` 1033 LUT WNS +0.037 ns，NR 1~2 轮 12~22 拍）。

## 仓库结构

```
softmax_proj/
├─ rtl/          Verilog RTL（14 个文件：softmax_top + 13 个子模块，含 PLA/种子 ROM）
├─ tb/           自校验 testbench（顶层 + exp/recip 单元）
├─ model/        定点 golden（项目规格书原版副本 + online/mask/seed 扩展）、PLA/种子 ROM 生成
├─ scripts/      回归/综合/功耗/扫描/基线/PV误差/作图/报告生成（一键 run_all.py）
├─ results/      全部实测汇总表（报告数字由此自动填入）
├─ report/       report.md / report.docx（最终报告）+ figs/
├─ syn/          15 个综合变体的时序/资源/功耗报告与日志（含 reg2reg/in2reg/out2reg 分路径组）
├─ sim/          仿真日志（大激励文件已清理，可再生）
└─ logs/         真实失败记录（注(10)证据）、时序优化历史、文献核对记录
HANDOFF.md       开发过程档案（五阶段 AI 接续的完整交接记录）
```

## 快速复现

需要 Windows + Python 3（numpy/matplotlib/python-docx）+ Vivado 2019.2（路径可用 `VIVADO_BIN` 覆盖）：

```powershell
cd softmax_proj
.\run_all.bat        # 回归 → 综合 → 门级功耗 → 扫描 → 基线 → 表/图 → 报告（约 45 分钟）
```

详见 [`softmax_proj/README.md`](softmax_proj/README.md)。随机种子固定（20261201），回归逐位可复现。

## 报告与声明

- 📄 最终报告：[`softmax_proj/report/report.docx`](softmax_proj/report/report.docx)（[Markdown 版](softmax_proj/report/report.md)）
- 报告含：背景与加速必要性论证、≥3 候选方案对比、微架构/定点细节、双轨验证、三级能效对比、h/iters Pareto、**真实工具失败记录与修复**（F1 时序违例等）、**AI 使用声明**。
- 本项目在作者任务书下由 AI 编程智能体完成大部分实现（Devin · Claude Fable 5.2 Max → Devin · Gemini 4 Hydrogen XHigh → OpenCode · Qwen4 Max Preview → OpenCode · Grok 4.7 → OpenCode · Qwen4 Max 五阶段接续），全部数据来自本机实际工具运行，声明范围见报告 §6.2 与 [HANDOFF.md](HANDOFF.md)。小组共 4 人，全体组员对提交内容负责，逐人贡献见报告 §6.3（姓名/学号/贡献待提交前填写）。
