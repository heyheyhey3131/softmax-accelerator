# softmax_proj_combined 修订说明（按 2026-12-06 独立验收评价）

修订日期：2026-12-07｜执行：Devin（Claude Fable 5.2 Max）｜对象：`softmax_proj_combined/`（基于提交 `97bb380`，未提交 git）
依据：`reviews/课程pj完成情况评价_softmax_proj_vs_combined_Devin-GPT6.2Astra-Max_20261206.md`

**结论**：除组员信息/贡献/提交（按要求未处理）外，评价列出的问题均已修改并用当前脚本完整重跑一次 `run_all.py`：11 步、`failed steps: none`（2026-12-07 10:28–11:56，Vivado/xsim 2019.2 build 2708876，`xc7z020clg400-1`）。严格 top-1 用一个新增的可选构建 `EN_TOP1=1` 解决；默认构建保持与原 golden 逐位一致，并在报告中明确写为“严格 top-1 未满足”。未改动 `softmax_proj/`、`softmax_proj_branch/`、`model/golden_model.py`、`report/members.json`。

## 1. 逐项处理

| # | 问题 | 处理 | 主要修改文件 | 验证结果（本批实测） |
|---|---|---|---|---|
| 1 | 严格 top-1：并列感知被当成严格 100% | 新增可选构建 `EN_TOP1=1`：保持 round-half-up，仅在并列时抬高最大项或压低并列项 1 码（方案 B）。评估后否决了“首最大 ceil / 其余 floor”（方案 A）：它在常规随机集上 MAX 即达 1.0323 LSB、sum_dev 最大 0.9961。原 golden 自身在 `N=256,[-1,0,-1×254]` 上 argmax 偏移，故“原 golden 逐位一致”与“严格 100%”互斥，只能分构建满足（报告 4.6 给出证明与边界） | 新增 `rtl/softmax_top1.v`、`model/golden_top1.py`、`tb/tb_top1.v`、`scripts/top1_eval.py`；改 `rtl/softmax_top.v`（`EN_TOP1`、先导元素）、`tb/tb_softmax_top.v`（独立严格 top-1 检查）、`scripts/gen_vectors.py`、`run_regression.py` | 4 个 `top1_*` 组 36,602 向量 / 3,878,646 元素逐位一致，TB 与 Python 两侧严格 top-1 未命中均为 0（其中 5,929 帧发生裁决）；`top1_unit` 4,000 帧任意乘积流通过；模型级 5 配置 × 24,048 行：严格 100%、MAX ≤ 1.0000 LSB、常规分布 0 元素被改动；被改动元素舍入前误差 ≤ 0.00089 LSB。默认构建 15 组 173,520 向量 / 19,439,503 元素逐位通过，`stim`/`rtl_out` 哈希与上一批 30/30 相同；默认构建严格未命中 16 帧，如实列出 |
| 2 | 掩码 SAIF 能效借错周期 | `run_power.py` 从每个负载自己的门级日志取 latency/period 写入功耗 CSV 并算四个派生指标；`make_tables.py` 逐行独立复算并核对，另存 `results/saif_energy.csv`；TB 的 CYC 行增加 `per_sum/per_cnt` | `scripts/run_power.py`、`make_tables.py`、`common.py`、`tb/tb_softmax_top.v` | `v2_nat_mask128`：291/292 拍，339.34 pJ/op、2.95 GOPS/W（总），48.48 pJ/op、20.63 GOPS/W（动态）。全部 25 个负载（原 22 + 新增 3）由原始门级日志与功耗报告只读复算，0 不符 |
| 3 | 报告口径 | 模板逐处修订：SAIF 动态功耗对比分别标明参照 `full`/h=0.125 与固化 `pla_h0p125`；跨算法与同算法 CPU 比值分表；“全域”改为已测集合/倒数子域；PV 常规与极端行分表分句；历史 F6（2025.2）与本批分行；严格/并列 top-1 分列；P99 用本批样本；写明 v2 RTL 继承自分支（已自行核对合并提交 18/18 RTL、6/6 模型与分支文本相同） | `report/report_template.md`、`scripts/analyze_limitations.py`、`run_sweep.py` | 报告无未替换占位符；依赖数据关系的固定措辞由 `build_report.py` 核对 |
| 4 | 公平基线 | `baseline_cpu.py` 新增与自然底 online 同算法的 CPU 整数实现（2NR/1NR，抽样逐位核对 golden）；固化 `pla_h0p125` 补同负载 SAIF | `scripts/baseline_cpu.py`、`run_power.py`、`make_tables.py` | 同算法：`v2_online_nat` 对 CPU E 12.1×、`v2_direct_seed2` 对 CPU D 2.21×；跨算法（CPU B）5.2×；对 FP32 numpy 0.88×。SAIF 动态：`full`/h=0.125 0.022 W、固化 PLA 0.013 W、直查 0.009 W（−59.1% / −30.8%） |
| 5 | 脚本门禁 | `run_power`：xsim/Vivado rc、ERROR/CRITICAL WARNING、SAIF 匹配非空且 ≥95%、三项功耗有效且总=动+静、活动文件一致、周期可解析；`run_synth`：违例变体不写任何 Fmax，MET 才给保证频率；`run_sweep`：TB 向量数、ERROR 行、转储完整性、组数；`build_report`：缺结果/门禁未过/不同批直接退出 | `scripts/run_power.py`、`run_synth.py`、`run_sweep.py`、`build_report.py` | 本批全部通过；CSV 中 7 个违例变体频率字段为空 |
| 6 | 工具版本与可移植性 | 版本取自 `vivado -version` 与各日志工具头，不再看路径；缺 DCP 时 `run_power` 报错并给步骤，下游按 DCP/网表哈希拒绝旧结果；README 写明 DCP 不分发 | `scripts/common.py`、`run_power.py`、`README.md` | 回归、综合、功耗三处均为 2019.2 / 2708876 |
| 7 | 证据清单 | 每变体 `syn/<变体>/build_manifest.json`（输入 RTL 哈希、generics、工具头、DCP/网表哈希）；`scripts/make_manifest.py` 生成并交叉核对 `results/manifest.json`；`run_all.py` 把 MD/docx/report_values/manifest 的 SHA-256 写入 `logs/run_all_final.log` | `scripts/run_synth.py`、`make_manifest.py`、`run_all.py` | manifest 一致性 OK（24 变体、25 负载、57 条回归原始输出哈希）；最终日志 4 个哈希与磁盘文件一致 |
| 8 | AI 声明 | 报告 §6.2 新增本轮阶段（改动、复核方式、风险），F6 历史与本批分开 | `report/report_template.md` | 已随报告生成 |
| 9 | 完整重跑与审计 | 见下 | — | 见下 |

## 2. 本批关键数字（均来自工具输出）

- 回归：19 组 + 4 项单元测试，210,122 向量 / 23,318,149 元素，全部通过。
- 综合：24 个变体，17 个必须收敛的全部 MET（`full` 699 LUT/614 FF/3 DSP，WNS +0.588；`v2_direct_seed2` 426/304/2，+0.582；`v2_online_nat` 576/398/2/0.5 BRAM，+0.388；`v2_direct_top1` 485/365，+0.686；`v2_online_nat_top1` 640/467，+0.414）。`EN_TOP1` 代价：+59 LUT/+61 FF（直查）、+64/+69（自然底），每帧 +2 拍（N=128：424 / 297 拍）。
- 门级 SAIF：10 个网表、25 个负载、4,980 帧全部 PASS。

## 3. 只读审计（跑完后执行，未改任何文件）

golden SHA-256 `6c4a607a…0099` 与资料包相同；回归哈希 57/57 与磁盘一致、默认组 30/30 与上一批相同；24 个变体的 CSV 与 `summary.txt`、`timing_route.rpt`、`util_route.rpt` 一致；25 个 SAIF 负载派生指标复算 0 不符；报告无 `{{…}}`、无标题泄漏；`logs/run_all_final.log` 为 `failed steps: none`、11/11 步，含 4 个文档哈希且全部匹配。

## 4. 剩余诚实边界

- **未处理（按要求）**：组员姓名/学号/逐人贡献仍为占位（报告中 8 处“（填写）”），elearning 提交未涉及。填写后需重跑完整 `run_all.py` 才能保持文档被日志封存。
- 默认构建严格 top-1 仍未满足，这是与原 golden 逐位一致的必然结果；`EN_TOP1=1` 的输出在并列行上不同于原 golden，其参考模型 `golden_top1.py` 与 RTL 同为本轮编写（缓解：构造性证明、任意乘积流单元测试、TB 独立 argmax 检查）。严格 top-1 有固有代价：个别并列行行和明显偏离 1（如 `t1_n152_forced_floor` 1.1875→0.5977，这是满足两项约束的唯一输出）。
- MAX ≤ 1 LSB、并列感知 top-1 等仍是已测集合上的结论；P99 建议目标在 `N=8 uniform`（0.940 LSB）未达到。
- 本批与上一批相比有两处数据变化需知悉：`full_p4p0` 本批为 −0.026 ns（2 个端点违例），基线已收敛的最高约束频点由 250 MHz 变为 200 MHz；`EN_TOP1=0` 变体功能逐位不变，但顶层 RTL 文本变化使资源有个位数 LUT 的浮动（如 `full` 693→699、`v2_online_nat` 567→576）。
- `iexp_nodsp` 首次启动遇到已记录的 Vivado 并行启动竞争（F2），自动重试后完成；该变体本就是违例探索点。
- CPU 同算法实现是 numpy 批量向量化单线程代码，非手工优化；CPU 计时受机器负载影响，不可跨批拼接。功耗均为工具估算，未上板，未做跨版本/跨器件复跑。
