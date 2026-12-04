# 题 13 Softmax 加速器（`softmax_proj`）

面向 Transformer 注意力的定点 Softmax 单算子加速器（课程设计第 13 题，base×1.4）：INT8 输入（缩放 `S=1/8`）、向量长度 `N=1..256` 运行时可配、safe softmax、Q0.8 输出、AXI4-Stream 接口；支持分段线性 PLA（`h∈{1,0.5,0.25,0.125}`）与 I-BERT `i-exp` 无 ROM 两条指数路线，倒数采用 LOD 种子 + 可配次数的 Newton–Raphson 迭代并共享流水乘法器。加分项：**online 单 pass base-2 softmax**（`cfg_mode=3`，仅 `EN_ONLINE=1` 构建，LOAD 遍同步完成 running max/sum，帧周期约 2N+56，见报告 §5.6）。

---

## 环境依赖

- **操作系统**：Windows（PowerShell / CMD）
- **Python 3.12**：需安装 `numpy`、`matplotlib`、`python-docx`
- **Vivado 2019.2**（含 `xsim` 仿真器与综合/实现工具链）：默认路径为 `D:\Applications\Xilinx\Vivado\2019.2\bin`，可通过环境变量 `VIVADO_BIN` 覆盖
- **目标器件**：`xc7z020clg400-1`（Zynq-7020 WebPACK）

---

## 目录结构

```text
softmax_proj/
├─ rtl/                  # 可综合 Verilog-2001 源代码（softmax_top 及各子模块）
├─ tb/                   # 自校验 Testbench（tb_softmax_top.v, tb_exp_unit.v, tb_recip.v）
├─ model/
│  ├─ golden_model.py    # 资料包原版定点 golden（未改动副本，轨 1 独立参照）
│  ├─ golden_ext.py      # 扩展加分路线（online base-2）定点 golden
│  ├─ gen_pla_rom.py     # PLA 系数 ROM 生成与一致性校验
│  └─ softmax_ref.py     # 逐向量 trace 与误差指标封装
├─ scripts/              # 自动化脚本（回归/综合/功耗/对比/扫参/作图/生成报告）
├─ results/              # 所有实测汇总表与 JSON（报告数字全部由此填入）
├─ report/
│  ├─ report_template.md # 报告模板（{{v:...}} / {{inc:...}} 占位符）
│  ├─ report.md          # 自动填数后的最终 Markdown 报告
│  ├─ report.docx        # 由 scripts/md2docx.py 导出的 Word 报告（正文小四 12pt）
│  ├─ members.json       # 4 名组员的 name / sid(11位) / contrib，封面与 §6.3 由此填入
│  └─ figs/              # 自动生成的全部图件（PNG）
├─ syn/                  # Vivado OOC 综合+实现各变体的报告、检查点与网表
├─ sim/                  # xsim 仿真工作目录与日志
├─ logs/
│  ├─ failures/          # 真实工具/时序失败日志与修复前后证据（课程注(10)）
│  ├─ syn_history/       # 时序优化各版综合记录
│  ├─ citation_check/    # 文献检索与摘要核对记录
│  └─ run_all_*.log      # run_all.py 分步日志
├─ whatif/               # 归约树字面实现代价对比实验（reduce_tree.v）
├─ run_all.bat           # 一键全流程入口
├─ run_regression.bat    # 一键仿真回归入口
├─ run_synth.bat         # 一键综合/实现入口
└─ run_sweep.bat         # 一键设计空间扫描入口
```

---

## 一键复现命令

在 `softmax_proj/` 目录下运行（全部随机试验采用固定种子基值 `BASE_SEED = 20261201`，回归结果逐位可复现）：

```powershell
# 1. 一键全流程（回归 → 全变体综合 → SAIF 门级功耗 → what-if 树 → CPU 基线 → 扫参 → online 误差评估 → 出表 → 作图 → 报告）
.\run_all.bat
# 或等价 Python 命令：
python scripts/run_all.py

# 2. 跳过综合与门级功耗（复用已有的 syn/ 结果，约 15 分钟）
python scripts/run_all.py --skip synth,power

# 3. 仅重新生成报告（report.md + report.docx）
python scripts/run_all.py --only report
```

分步入口：

```powershell
.\run_regression.bat                 # 全量仿真回归（单元穷举 + 顶层全配置，约 13-15 分钟）
.\run_regression.bat --quick         # 冒烟回归（每配置少量随机向量）
.\run_synth.bat --all                # 全变体 Vivado OOC 综合+实现（默认 3 并发且启动错峰 25s，约 20 分钟）
.\run_synth.bat --collect            # 不重跑 Vivado，仅从 syn/*/ 重新汇总 results/synth_summary.*
.\run_sweep.bat                      # h / iters 设计空间扫描 + RTL 关键点复核 + Pareto/误差图
python scripts/run_power.py                        # full 的 SAIF，结果 results/power_saif.*
python scripts/run_power.py --variant full_online  # online 的 SAIF，结果 results/power_saif_full_online.*
python scripts/whatif_tree.py        # N=256 字面归约树综合代价实验
python scripts/baseline_cpu.py       # 本机 CPU 基线实测（FP32 numpy / 定点复现 / golden 整数 / sgemm）
python scripts/online_eval.py        # 加分项 online 单 pass 的定点误差单独评估（需先有回归与综合结果）
python scripts/pv_eval.py            # 下游 O=P·V 误差传播评估（相对 L2 / 余弦，P1-4）
python scripts/make_tables.py        # 生成性能/能效/三级对比表与资源/对比图
python scripts/plot_arch.py          # 生成框图与 FSM 周期图
python scripts/plot_wave.py          # 跑 VCD 仿真并绘制接口时序波形图
python scripts/build_report.py       # 由 report_template.md + results/* 生成 report.md 与 report.docx
```

封面与 §6.3 的组员信息从 `report/members.json` 读取（4 人，每项含 `name` / `sid` / `contrib`，学号须 11 位数字，脚本会校验）。填写后重跑 `build_report.py` 即可，无需改模板。正文为小四（12 pt）。

若 `Vivado` 不在默认安装目录，运行前先设置环境变量：

```powershell
$env:VIVADO_BIN = "D:\Applications\Xilinx\Vivado\2019.2\bin"
```

---

## `results/` 输出文件索引

| 文件 | 生成脚本 | 说明 |
|---|---|---|
| `regression_summary.md` / `regression.json` | `run_regression.py` | 单元测试、顶层各组 bit-exact 统计、覆盖率汇总 |
| `track2_errors.csv` | `run_regression.py` | 轨 2（RTL 实际输出 vs FP）按配置/N/分布的误差明细 |
| `cycles.csv` | `run_regression.py` | TB 实测各模式下 cycles/vector、帧周期及各 FSM 状态拍数 |
| `synth_summary.md` / `synth_summary.csv` | `run_synth.py` | 各综合/实现变体的时序、资源、Fmax 与矢量无关功耗 |
| `modules.md` | `make_tables.py` | 主设计 `full` 实现后分模块资源占用（来自 `util_route_hier.rpt`） |
| `power_saif.md` / `power_saif.csv` | `run_power.py` | full 网表门级 bit-exact 校验与 SAIF 标注功耗 |
| `power_saif_full_online.md` / `.csv` | `run_power.py --variant full_online` | online 网表的 SAIF；匹配数是 read_saif 的 Design nets matched |
| `perf_energy.md` / `perf_energy.csv` / `metrics.json` | `make_tables.py` | 200 MHz 吞吐、GOPS、pJ/op、GOPS/W（总功耗与仅动态两口径） |
| `cpu_baseline.md` / `.csv` / `.json` | `baseline_cpu.py` | 本机单线程 CPU 基线吞吐与 sgemm 参照 |
| `compare.md` | `make_tables.py` | CPU 基线、已发表工作、本设计的三级对比表 |
| `sweep_summary.md` / `sweep_golden.csv` / `sweep_rtl_keypoints.csv` | `run_sweep.py` | `h` 与 `iters` 设计空间扫描表及 RTL 关键点复核 |
| `online_eval.md` / `online_eval.csv` | `online_eval.py` | online 单 pass vs FP base-2 误差、renorm 截断影响、base-2/base-e 函数差异、周期/资源对比 |
| `limitations.md` / `limitations.csv` | `analyze_limitations.py` | 遗留精度指标根因（h 工作点 / P99 量化底）+ 对抗边界向量对比 + 输出和“余数吸收”修正验证；不改 RTL/golden |
| `pv_eval.md` / `pv_eval.csv` | `pv_eval.py` | 下游 O=P·V 误差传播（相对 L2 / 余弦相似度，P1-4） |
| `online_equiv_scale.csv` | `online_eval.py` | 1/ln2 折进上游 INT8 后 online base-2 vs 自然底 FP softmax 的实测误差（P1-2） |
| `seed_rom.csv` | `model/gen_seed_rom.py` | SEED_LUT 尾数种子表明细（P1-4） |
| `whatif_tree.md` / `whatif_tree.csv` | `whatif_tree.py` | 字面 `max_tree` / `sum_tree`（N=256）综合资源对比 |
| `report_values.json` | `build_report.py` | 报告模板替换用到的全部实测键值快照 |

---

## `syn/` 综合变体说明

- `full`：主设计（PLA 4 档 `h` 运行时可配 + `i-exp`），约束 5.0 ns（200 MHz）
- `full_p4p0` / `full_p3p5` / `full_p3p0`：主设计 Fmax 探索，约束分别为 4.0 ns / 3.5 ns / 3.0 ns
- `pla_h1` / `pla_h0p5` / `pla_h0p25` / `pla_h0p125`：仅保留 PLA 路线且固定 `FIX_H=0..3`（16/32/64/128 段）
- `iexp`：仅保留 `i-exp` 路线（`FIX_MODE=1`，无 ROM）
- `full_online`：主设计 + online 单 pass base-2 路线（`EN_ONLINE=1`，`cfg_mode=3`），约束 5.0 ns
- `full_mask`：主设计 + Attention Mask 数据通路（`EN_MASK=1`，`s_axis_tuser`），约束 5.0 ns（P1-3）
- `full_seed` / `full_online_seed`：尾数种子倒数（`SEED_LUT=1`，NR iters 1~2），后者叠加 online（P1-4）
- `pla_h0p5_nodsp` / `iexp_nodsp`：禁用 DSP48（`-max_dsp 0`），用于纯 LUT 口径面积对照
- `whatif_max_tree` / `whatif_sum_tree`：字面归约树综合对照实验

---

## 已知限制与使用说明

1. **工作点选择（P0-1 升级）**：项目规格书默认 `h=0.5` 最坏输出误差约 2.44 LSB、`h=0.25` 在段中点合法输入上可达 1.29 LSB，均不满足 `MAX ≤ 1/256`；**验收配置升级为 `cfg_h=3`（h=0.125）、`cfg_iters=4`、`cfg_mode=0`**（INT8 可达值全落网格节点 t=0，消除插值正偏，全合法输入空间 MAX≤1 LSB）。TB 复位默认已是 `cfg_h=3`，激励文件仍逐帧写入 h。4 类对抗边界向量已纳入定向回归。`top-1` 采用**并列感知**口径（N=256 近并列输入下严格 argmax 会偏移，Q0.8 固有）；P99≤0.5 LSB 在 N=8/64 未闭合；`i-exp` 最坏误差 1.20 LSB。
2. **输出和归一化**：Q0.8 逐元素 round-half-up 舍入使输出和略偏离 1（N=256 attn 平均偏差约 0.019），极端 knife-edge 合法输入下可达 1.4961；本设计未做余数吸收修正（下游可选，见报告附录 B）。
3. **功耗与基线口径**：FPGA 功耗为 Vivado `report_power` 估算值（不是上板实测，不含 I/O 缓冲）。验收点 h=0.125（`pla_n128_h0125`）、h=0.25 与 online 均已有 SAIF；h=0.5 负载仅作对照。CPU 定点对照已同步到 h=0.125；CPU 功耗按标称 PBP 28 W 估算（非实测）。未做 GPU 基线与 ASIC 后端。
4. **接口时序（OOC 口径）**：`remove_from_collection` 不能写进 XDC（Vivado 2019.2 会丢弃整句 `set_input_delay`，见 `logs/failures/F5_input_delay_xdc/`）。当前脚本在综合后用 Tcl 施加输入 delay，并以 `check_timing` 的 `no input delay = 0` 为通过条件。输入 hold 的 `set_false_path` **仅为 OOC 阶段豁免**，系统级集成后须在共享时钟树下重新签核 I/O hold/setup。布线后时序按 reg-to-reg / in2reg / out2reg 分路径组报告；外部延迟预算随周期联动（20%），`1/(T−WNS)` 折算不能当作保证频率。
5. **工具使用注意事项**：Windows 下 Vivado 并发启动限 ≤2~3 个且需错峰 25 s（`run_synth.py` 已内置处理）；通过 `.bat` 调用 `xsim` 时含 `=` 的参数需加引号（`scripts/common.py` 已处理）。
6. **online 路线的函数语义**：base-2 softmax 等价于 softmax(x·ln2)，不是 e 底 softmax 的近似；用于注意力归一化需把 1/ln2 折进输入缩放（实测含 INT8 舍入与饱和代价，见 `results/online_eval.md` C 节）或微调模型。默认构建（`EN_ONLINE=0`）不含该路径，行为与 MVP 逐位一致。
7. **可选扩展**：`EN_MASK=1` 补齐 Attention Mask 完整数据通路（`s_axis_tuser`，9 bit 输入缓冲，`any_valid` 全屏蔽行输出全 0，独立 `golden_mask`）；`SEED_LUT=1` 用 64 项尾数种子表把 NR 降到 1~2 轮（12~22 拍，独立 `golden_seed`）。两者默认 0，主设计行为/资源不变。
