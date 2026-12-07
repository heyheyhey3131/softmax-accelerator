# 题 13 Softmax 加速器（`softmax_proj_combined`）

面向 Transformer 注意力的定点 Softmax 单算子加速器（《先进数字集成电路设计》课程设计第 13 题，base×1.4）：INT8 输入（缩放 `S=1/8`）、向量长度 `N=1..256` 运行时可配、safe softmax、Q0.8 输出、AXI4-Stream 接口。

## 交付内容

- **指数路线**：PLA 分段线性、I-BERT `i-exp`、95 项直查 Exp LUT。
- **倒数**：64×16-bit 无减法种子表 + 1~2 步 Newton–Raphson。
- **单遍归一化**：自然底 Online Softmax（`e^(q/8)=2^k·M`，LOAD/OUT 复用单口 ROM）。
- **Attention Mask**：全模式 1-bit `s_axis_tuser` 数据通路。
- **严格 top-1**：`EN_TOP1=1` 并列裁决构建，首索引 argmax 与首个最大输入一致。
- **验证**：全量 bit-exact 回归、布线后门级仿真、SAIF 功耗、CPU 基线、设计空间扫描与跨器件复跑。

## 关键结果

| 指标 | 结果 |
|---|---|
| 功能回归 | 210,122 向量 / 23,318,149 元素，全 bit-exact |
| 严格 top-1 构建 | 36,602 向量，TB 与 Python 独立检查均 0 未命中 |
| 综合 | 24 个变体，17 个必过变体全部 MET |
| 门级 SAIF | 10 个网表、25 个负载、4,980 帧，全部 PASS |
| 功耗 | Vivado 布线后门级网表 SAIF 估算，非板上实测 |

详细数据、证明与边界见 `report/report.md`。

## 环境

- Windows（PowerShell / CMD）
- Python 3.12+：`numpy`、`matplotlib`、`python-docx`
- MinGW `gcc`（用于 `-O3 -march=native` 编译原生 C 基线）
- Vivado（含 `xsim`、综合与实现工具链），版本与 build 号从工具日志头读取
- 主器件默认 `xc7a100tcsg324-1`，跨器件复跑默认 `xc7k70tfbv676-1`

## 一键复现

```powershell
cd softmax_proj_combined
.\run_all.bat
# 或
python scripts/run_all.py
```

完整流程包含回归、主器件全变体综合实现、跨器件复跑、门级 SAIF 功耗、what-if 树、CPU 基线、设计空间扫描、online 评估、边界证明、制表、作图与报告生成。

## 证据与复现说明

- `syn/<变体>/build_manifest.json`：输入源、工具版本、器件、generics、DCP/网表/报告哈希。
- `results/manifest.json`：源文件、回归、综合、跨器件与 SAIF 负载的同批证据清单。
- `logs/run_all_final.log`：完整流程日志与最终文档哈希。
- `.gitignore` 不包含 `*.dcp`；只重算功耗时需先运行 `python scripts/run_synth.py --only <变体>`，再运行 `python scripts/run_power.py --variant <变体>`。脚本会拒绝缺失或哈希不匹配的旧产物。

封面与 §6.3 成员信息见 `report/members.json`。
