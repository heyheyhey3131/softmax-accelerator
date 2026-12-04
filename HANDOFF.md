# 题13 Softmax 加速器 · 交接文档（供任意模型继续开发）

> **阅读顺序**：下文 §0 至 §0.1 是 2026-12-01 17:55 之前的交付记录，其中 WNS=+0.809 ns 没有约束输入 delay，不能当作完整接口时序。

## 0.2 评审修订（2026-12-01 21:00）

F5 已修复并重跑 `full`、`full_online`。`remove_from_collection` 在本机 Vivado 2019.2 的 XDC 和 batch Tcl 里都不能用。当前约束是显式 `get_ports` 输入建立时间（周期的 20%）加输出延迟；输入 hold 设 `set_false_path`，因为 OOC 虚拟时钟源延迟为 0，会相对片内约 1.7 ns 时钟插入延迟报出约 0.13 ns 的虚假 hold 违例。

| 变体 | WNS | WHS | 输入 delay 缺失 | LUT / FF / DSP | 违例端点 |
|---|---:|---:|---:|---|---:|
| full | +0.807 ns | +0.091 ns | 0 | 694 / 613 / 3 | 0 |
| full_online | +0.389 ns | +0.032 ns | 0 | 912 / 715 / 3 | 0 |

证据：`syn/full/summary.txt`、`syn/full/timing_route.rpt`、`logs/failures/F5_input_delay_xdc/`。

### 0.3 第四阶段与全量重跑（OpenCode · Grok 4.7，2026-12-02）

12 个综合变体已于 12-02 12:31–12:43 全部按新约束重跑，`input_delay_missing=0`、`out_delay_missing=0`。回归 15:33–15:48 全量重跑（156,505 向量 PASS），`regression_hashes.txt` 由脚本自动生成。报告 §6.2 已补第四阶段声明。根 README 与子 README 的 SAIF 说明、AI 阶段数已统一为四阶段。

最终全量 `run_all.py` 于 2026-12-02 21:41 完成（`failed steps: none`），综合、回归、功耗、扫描、报告为同一批次。12 个变体 `input_delay_missing=0`、`out_delay_missing=0`、无 CRITICAL WARNING。封面姓名/学号仍须作者填写（`REPORT_AUTHOR` 等环境变量）。

### 0.4 第五阶段：第三方验收对照修订（OpenCode · Qwen4 Max，2026-12-04）

按 `第三方验收修改建议.md` 完成除组员信息/贡献外的全部修改建议（组员姓名/学号/贡献仍留 `report/members.json` 待作者填写）：

- **P0-1**：验收工作点升级 `cfg_h=3`（h=0.125，t=0 精确查表消除段中点插值正偏）；4 类合法 INT8 对抗边界向量（N=128 [0,-37×127]、N=236 [0,-57×235]、N=256 [-1,0,-1×254]、N=255 [0×8,-28×247]，精确复现 1.4961 行和的尾项值为 -28）纳入 `gen_vectors.py` 定向回归与 `run_sweep.py` 扫描；top-1 收紧为并列感知口径并披露严格 argmax 偏移；`run_power.py` 补 `pla_n128_h0125` SAIF；`analyze_limitations.py` 改用 h=0.125 验收并增对抗向量逐条对比。
- **P0-2**：`synth.tcl` 增布线后 reg2reg/in2reg/out2reg 分路径组报告与片内 WNS/非输出违例端点字段；`run_synth.py` 停止用含变比 io_delay 的违例值反推 Fmax，改报各变体片内 reg-to-reg WNS 与“已通过最高实测频点”；报告明确 OOC 输入 hold 豁免≠板级签核。
- **P0-3**：§5.6 “舍入”勘误为“右移 4 位截断”；`make_tables.py` 补齐 h025/h0125/uniform/online 的 SAIF 能效列；`baseline_cpu.py` 定点对照同步 h=0.125；§5.5 区分最快/中位吞吐、弱化标称 PBP 能效比。
- **P0-4**：全文“资料包”改正式表述、清理 AI 交接口吻、§6.5 重复拼接的 limitations 移入附录 B。
- **P1-1/P1-2**：recip guard 加 `max_fanout`/`direct_reset`；online_acc 预解码 ds≥29 清零（分裂加法器实测更差已弃用，保留单级移位+加）；均保持 bit-exact。片内 WNS 布局布线敏感，以当次布线后报告为准。
- **P1-3**：`EN_MASK=1` Attention Mask 完整数据通路（`s_axis_tuser`、9 bit in_buf、`any_valid` 全屏蔽行输出全 0），独立 `model/golden_mask.py`，回归组 `mask`，综合变体 `full_mask`。
- **P1-4**：`SEED_LUT=1` 64 项尾数种子倒数（NR 1~2 轮，12~22 拍），独立 `model/golden_seed.py` + `model/gen_seed_rom.py`，回归组 `seedlut`，变体 `full_seed`/`full_online_seed`；新增 `scripts/pv_eval.py` 下游 O=P·V 误差评估；`online_eval.py` 增 1/ln2 等效缩放实测（暴露 INT8 饱和代价）。

红线不变：`model/golden_model.py` 与 `题13_资料包/` 未改动；默认构建（EN_ONLINE/EN_MASK/SEED_LUT=0）与 MVP 逐位一致；报告数字由脚本从 results/ 生成。


> 生成时间：2026-12-01 · 前任：Devin（Claude Fable 5.2 Max，会话 `veiled-search`，因订阅额度耗尽被手动中止，累计约 56.7 万 tokens）
> **MVP 已完整交付并全部验收通过**；剩余工作 = 少量收尾（P0）+ online 单 pass 加分项（P1，补丁已备好未应用）+ RMSNorm 加分项（P2，未开始）+ 最终复跑（P3）。
> 本文档自包含，可直接作为新模型的任务输入。若 Devin 额度恢复，也可用 `resume_session_id="veiled-search"` 续跑（上下文仍在），但本文档足以让任何模型接手。

---

## 0 最新状态更新（2026-12-01 ~17:00，第二任接续后）

第二任：Devin **Gemini 4 Hydrogen XHigh**（会话 `long-background`；第一选择 Gemini 4 Neon XHigh 会话 `meowing-stag` 因模型级限流未开工）。**Devin 账户周额度已彻底耗尽**（resource_exhausted，账户级，换模型无效；充值/自动续费入口 https://app.devin.ai/settings/usage）。中断时进度：

| 任务 | 状态 | 说明 |
|---|---|---|
| P0 收尾 | ✅ 完成 | `softmax_proj/README.md` 已写好；`md2docx.py` 修复（&nbsp;→\u00a0、表格 cantSplit/tblHeader）；`fig_resources.png` 已嵌入报告 §5.1（图号顺延）；report.docx 重建并验证：219 段/28 表/**9 图**/0 缺陷 |
| P1-1 备份+补丁 | ✅ 完成 | 备份在 `logs/backup_pre_online/`（rtl/tb/scripts/model）；`fix_online.py` 与 `fix_online2.py` **已成功应用，切勿再次应用**（精确匹配 assert 会失败）。RTL 现含 EN_ONLINE 门控 online 路径（默认 0，MVP 行为不变） |
| P1-2 回归 | ⚠️ 半成 | 快速回归 **PASS**：n128 组 32102 向量 + online 组 13472 向量全 bit-exact（含 acc>2^24 定向用例，recip 单元 13104 条全过）。**online 实测：N=128 = 312 cycles（=2N+56，PLA 451 的 69%），MAX≤1.00 LSB、top-1 100%**。全量回归刚跑到单元测试即被额度中断（日志 `logs/regression_full_with_online.log` 止于 16:58:26），**需重跑** `python scripts/run_regression.py` |
| P1-3 综合+评估 | ❌ 未做 | full_online 变体综合（run_synth.py，先读脚本确认参数名）、`online_eval.py` |
| P1-4 报告集成 | ❌ 未做 | build_report.py 加 online 数值、report_template.md 新增 §5.7、更新摘要/§6.5 |
| P2 RMSNorm | ❌ 未做 | 可选 |
| P3 最终复跑 | ❌ 未做 | **RTL 已变（补丁后），syn/ 与报告现有数字描述的是补丁前构建，必须全量 run_all.py 刷新**（默认构建应逐位不变，需回归证实） |

**接手者注意**：本文档 §7-P1 的"步骤 1 备份、步骤 2 应用补丁"已完成，直接从**步骤 4 快速回归复核 → 步骤 5 全量回归**开始；其余步骤与红线不变。当前 `results/regression_summary.md` 是快速回归（45574 向量）的结果，不是全量。

### 0.1 第三任接管并完成（OpenCode · Qwen4 Max Preview，2026-12-01 17:10~17:55）✅ 项目已交付

用户选择在 OpenCode 内直接完成剩余工作（不再依赖 Devin）。**P0/P1/P3 全部完成，P2 RMSNorm 不做（§6.5 如实声明）**。最终全量 `run_all.py` 于 17:50 通过（`failed steps: none`），报告 17:53 重建并终检。

**最终实测数字（以 results/ 与 report/ 为准）**：
- 回归：**156,505 向量 / 17,725,639 元素全 bit-exact**（含 online 组 13,472 向量 vs golden_ext；recip 单元 13,104 条含 acc>2²⁴；NR 断言 156,505 次；饱和 2131=2131；online renorm 38,670 次、最大移位 31）。
- 综合（xc7z020-1）：full @5ns **MET** WNS=+0.809ns，695 LUT/613 FF/3 DSP；**full_online @5ns MET** WNS=+0.326ns，914 LUT/732 FF/3 DSP，0.129W（dyn 0.026W）。
- ⚠ 唯一变化：补丁后 **full_p4p0（4ns 探索）由 MET 变为 1 端点违例 35ps**（PLA MAC 的 DSP C→P 路径，布局敏感）；200MHz 目标不受影响。报告摘要/§5.1/F1 已如实改写，补丁前结果存档于 `logs/syn_history/pre_online_p4p0_note.txt`。
- online 性能：N=128 帧周期 313 拍（PLA 452，**−30.8%，1.44×**），81.8 Melem/s，394 pJ/op（总）/79（动态），2.54/12.6 GOPS/W；N=256 90.0 Melem/s。误差 vs FP base-2：MAX=1.00 LSB、top-1 100%（12 组 N×分布×到达顺序）。
- 报告：report.md + report.docx（237 段/30 表/9 图，0 占位符残留）；新增 §5.6 online 章节（原小结改 §5.7）；AI 声明覆盖 Fable 5.2 Max / Hydrogen XHigh / Qwen4 Max Preview 三阶段。
- 清理：sim/ 可再生大文件（stim.txt/rtl_out.txt）已删，180MB→17MB；sim.log、results/、syn/、logs/failures/ 等证据全保留。

**提交物**：`softmax_proj/report/report.docx`（elearning 提交）；复现包 = softmax_proj 全目录（run_all.bat 一键复现）。HANDOFF.md 留存为开发过程档案。

---

## 1 任务与验收标准

**题目**（`数集-课程pj-1.docx` 第13题，base×1.4）：设计大模型相关算法的典型算子加速电路关键模块。本项目选定 **Softmax 单算子加速器**：INT8 输入（S=1/8）、N=8/64/128/256 可配置（实际支持任意 1..256）、safe softmax、Q0.8 输出、AXI4-Stream。

**规格来源**：`题13_资料包/题目13_项目资料包.docx`（§5 微架构、§7 验证、§8 对比、§10 报告骨架）。纯文本提取件在 `C:\Users\30471\AppData\Local\Temp\opencode\pkg_doc.txt` 与 `pj_req_full.txt`（temp 可能被清理，必要时用 python-docx 重新提取）。

**课程硬性注记**：注(4) 文献调研+现状回顾+加速必要性+方案选择依据；注(5) ×1.4 不强制后端 P&R，但需综合时序；注(7) 贡献说明（小组完成，4 人，逐人填写）；注(9) AI 使用声明、严禁编造数据；注(10) ≥1 次真实工具失败记录及修复。

**验收清单与现状**：

| # | 验收项 | 状态 |
|---|---|---|
| 1 | RTL vs golden_model 全用例 bit-exact（N=8/64/128/256，h 各档、iters 各档、PLA+iexp） | ✅ 143033 向量 / 16226832 元素全 PASS |
| 2 | 定点 vs FP32：MAX ≤ 1/256，top-1 100% | ✅ h=0.25 时 MAX=1.00 LSB、top-1 100%（h=0.5 为 2.44 LSB 不达标，i-exp 最坏 1.20 LSB 略超——均已如实写入报告，属算法事实而非 bug） |
| 3 | 综合无时序违例 + 资源/频率/功耗实测 | ✅ full @5ns WNS=+0.563ns，@4ns 也 MET；11 个变体综合+布线完成 |
| 4 | h/iters 扫描表 + Pareto 图 | ✅ results/sweep_summary.md + report/figs/fig_pareto.png 等 |
| 5 | i-exp vs PLA 面积/精度对比 | ✅ 两条路线均综合（含禁 DSP 口径） |
| 6 | CPU 基线 + 已发表工作对照 | ✅ results/cpu_baseline.md、compare.md（文献数字核对记录在 logs/citation_check/） |
| 7 | 报告 md+docx（失败记录/AI声明/贡献/复现） | ✅ report/report.md（69KB）+ report.docx（1.1MB）；**README.md 缺失**（报告 §6.4 引用了它） |
| 8 | 一键复现脚本 | ✅ run_all.bat / run_regression.bat / run_synth.bat / run_sweep.bat + scripts/run_all.py，最后一次全流程 `failed steps: none` |

---

## 2 目录结构与关键文件

```
D:\Agent_Projects\xyf_final_proj\
├─ 题13_资料包\               # 原始资料（只读，勿改）：主题目 docx、golden_model.py、README、参考链接
├─ 数集-课程pj-1.docx          # 课程要求原文
├─ 课程pj选题调研与评价_合并版.docx
├─ HANDOFF.md                 # 本文档
└─ softmax_proj\              # ★ 全部交付物
   ├─ rtl\                    # 13 个 Verilog 模块（Vivado 2019.2 xsim 验证过）
   │   ├─ softmax_top.v       # 顶层：7 状态 FSM + 配置寄存器 + AXIS 接口
   │   ├─ softmax_exp_unit.v / softmax_exp_pla.v / softmax_exp_iexp.v / softmax_pla_rom.v
   │   ├─ softmax_max.v / softmax_sub_clamp.v / softmax_in_buf.v
   │   ├─ softmax_recip.v     # LOD 种子 + NR×iters（共享乘法器）
   │   ├─ softmax_mul25.v     # 多周期共享乘法器（rm=r−1 表示，舍入并入 DSP C 端口）
   │   ├─ softmax_requant.v / softmax_out_fifo.v
   │   └─ softmax_online_acc.v  # ⚠ P1 加分项新模块，已写好但【未集成】（不在 common.py RTL_FILES）
   ├─ tb\                     # tb_softmax_top.v（自校验+覆盖率探针）、tb_exp_unit.v、tb_recip.v
   ├─ model\
   │   ├─ golden_model.py     # ★ 资料包 golden 的未改动副本 = 轨1参照，【绝对不可修改】
   │   ├─ gen_pla_rom.py      # PLA 系数 ROM 生成
   │   ├─ softmax_ref.py      # 逐向量 trace 参考（供 TB 激励/期望）
   │   └─ golden_ext.py       # ⚠ P1 online base-2 定点 golden，已数值验证（见 §7-P1）
   ├─ scripts\                # 全部自动化（Python）
   │   ├─ run_all.py          # 一键全流程：regression→synth→power→whatif→baseline→sweep→tables→figs→report
   │   ├─ run_regression.py / gen_vectors.py / common.py（RTL_FILES、xsim 调用封装）
   │   ├─ run_synth.py / synth.tcl / timing_probe.tcl
   │   ├─ run_power.py / power_saif.tcl   # 门级仿真 + SAIF 标注功耗
   │   ├─ whatif_tree.py / whatif_tree.tcl  # 归约树字面实现代价实验
   │   ├─ baseline_cpu.py / run_sweep.py / make_tables.py
   │   ├─ plot_arch.py / plot_wave.py     # 框图/FSM/波形图
   │   ├─ build_report.py / md2docx.py    # 报告数字从 results/* 自动填入 + docx 导出
   │   └─ online_eval.py      # ⚠ P1 online 评估脚本（已写好，待集成后使用）
   ├─ results\                # 所有汇总表（regression_summary / synth_summary / perf_energy / compare / sweep_summary / cpu_baseline / whatif_tree / metrics.json ...）
   ├─ report\
   │   ├─ report.md / report.docx         # 最终报告（六节骨架齐全）
   │   ├─ report_template.md              # 模板（build_report.py 填数）
   │   └─ figs\               # 9 张图：arch/fsm/wave/pareto/iters/exp_err/err_hist/resources/compare
   ├─ syn\<变体>\             # 11 个 Vivado 变体：full、full_p4p0/p3p5/p3p0、pla_h1/h0p5/h0p25/h0p125、iexp、*_nodsp、whatif_*；各含 timing/util/power 报告与日志
   ├─ sim\<组>\               # xsim 回归现场（stim.txt/rtl_out.txt 很大，可再生，见 P0-4）
   ├─ logs\
   │   ├─ failures\           # ★ 注(10) 证据：F0_xsim_plusarg、F1_timing_violation_v1、F2_vivado_parallel_start、F3_xsim_dumpfile_name、F4_power_saif_tcl
   │   ├─ syn_history\        # F1 各版 RTL 的时序演进
   │   ├─ citation_check\     # 文献数字 vs OpenAlex 摘要核对记录
   │   ├─ dev_patches\        # ★ P1 补丁：fix_online.py（17KB，RTL/TB/脚本）、fix_online2.py（5.6KB，回归/综合/表格）——已从 temp 抢救至此，【未应用】
   │   └─ run_all_*.log       # 最后一次全流程日志（全部 OK）
   ├─ whatif\reduce_tree.v
   └─ run_all.bat / run_regression.bat / run_synth.bat / run_sweep.bat
```

---

## 3 环境与工具链（含已知坑）

- **OS/Shell**：Windows，PowerShell。Node CLI 须用 `npx.cmd` 等（本任务基本用不到）。
- **Python 3.12.10**：numpy 2.3.5、matplotlib 3.11.0、python-docx 已装。
- **Vivado 2019.2**：`D:\Applications\Xilinx\Vivado\2019.2\bin`（脚本支持 `VIVADO_BIN` 环境变量）。含 xsim。**没有** iverilog/verilator/yosys。器件 xc7z020clg400-1（WebPACK 免费，license 已验证可用）。
- **实测耗时**：全量回归 ~13 min（769s，10 个 xsim 作业 5 并行）；全部综合变体 ~20 min；run_all 全流程 ~40 min。长命令务必给足超时。
- **已知坑（全部来自真实失败记录，勿重蹈）**：
  1. 通过 .bat 调 xsim 时，含 `=` 的参数（如 `-testplusarg STIM=...`）必须加引号，否则 cmd.exe 在 `=` 处拆参（F0/F3，已在 common.py 修复）。
  2. `$dumpfile` 必须用字面量文件名，reg 变量会被截断反序（F3）。
  3. **Vivado 进程并发启动 ≤2~3 个且错开 25s**，否则公共 Tcl 文件读取竞争导致 Synthesis failed（F2，run_synth.py 已内置错峰+重试）。
  4. SAIF 功耗 tcl 中不要写不带对象的 `report_switching_activity`，会吞掉 report_power（F4）。
  5. 模块级 `use_dsp="yes"` 会把减法器/宽加法器也塞进 DSP48 造成级联路径违例（F1）——已移除，勿加回。
  6. 给 `rm` 寄存器与 PLA ROM 输出寄存器保留 `keep` 属性，防止综合器吸收进 DSP 输入寄存器形成新关键路径（F1 v3→v4 教训）。

---

## 4 权威实测数据（供核对；报告数字由脚本生成，勿手改/编造）

**回归**（results/regression_summary.md，种子基值 20261201）：
- 143033 向量 / 16226832 元素，轨1 全 bit-exact；单元 exp 20520 条、recip 12494 条全过；recip 延迟恒 42 cycles（iters=4）。
- 覆盖：PLA 段命中 16/16、32/32、64/64、128/128；i-exp z 命中 24/24；clamp 事件 4877782；饱和 golden 预期 2001 = DUT sat_cnt 2001；NR 断言 143033 次全过；除零保护触发 0（safe softmax 下不可达，符合预期）。
- 用例含 all_equal/all_min/alternating/one_dominant/ramp/sparse_peak/uniform×70000/attn×70000/odd_len（N=1..255）/协议异常（early_tlast、no_tlast、cfgn0、cfgn_gt256、iters 越界）。

**综合/实现**（results/synth_summary.md，OOC 综合+布线，端口外部延迟=周期 20%）：

| 变体 | 约束 | WNS | 时序 | LUT | FF | DSP | 功耗(W) |
|---|---|---|---|---|---|---|---|
| full（主设计，运行时全可配） | 5ns | +0.563 | MET（Fmax 225.4MHz） | 702（60 LUTRAM） | 613 | 3 | 0.125（动 0.022+静 0.103） |
| full_p4p0 | 4ns | +0.022 | MET（251.4MHz） | 707 | 664 | 3 | 0.133 |
| full_p3p5 / full_p3p0 | 3.5/3ns | −0.479/−0.776 | VIOLATED（Fmax 探索，如实记录） | 714/739 | 646/663 | 3 | — |
| pla_h1 / h0.5 / h0.25 / h0.125 | 5ns | +0.719/+0.666/+0.822/+0.807 | 全 MET | 350/354/358/377 | 381/387/386/385 | 3 | 0.118 |
| iexp | 5ns | +0.369 | MET（215.9MHz） | 523 | 493 | 2 | 0.121 |
| pla_h0p5_nodsp / iexp_nodsp | 5ns | −3.709/−3.423 | VIOLATED（纯 LUT 口径，~115/119MHz） | 1205/1281 | 679/709 | 0 | 0.151/0.149 |

**性能**（iters=4，@200MHz，results/perf_energy.md）：
- cycles/vector：PLA N=8/64/128/256 = 91/259/451/835；i-exp = 97/265/457/841。
- PLA N=128：2.26µs/vector，56.6 Melem/s，0.227 GOPS（ops/elem=4），552 pJ/op（总功耗）/ 97 pJ/op（仅动态），GOPS/W 1.81 / 10.3。N=256：61.2 Melem/s。
- SAIF 门级仿真标注功耗（run_power.py）：pla_n128 0.125W、iexp_n128 0.126W 等，网表功能仿真全 PASS。

**误差（轨2，含边界用例最坏值）**：h=1 → 8.09 LSB；h=0.5 → 2.44；**h=0.25 → 1.00（达标）**；h=0.125 → 1.00（触量化底）；i-exp → 1.20（N=256 边界略超，如实报告）；iters=3@h0.25 → 1.49 LSB（故 iters=4 必需）。top-1 一致率全 100%。sum_dev≈0.019（N=256 attn，Q0.8 舍入所致，已声明未做余数修正）。

**CPU 基线**（i5-1240P，results/cpu_baseline.md）：N=128 fp32 numpy 12.27ns/elem（81.5 Melem/s）、定点复现 49.35ns（20.3）、golden 整数 97.08ns（10.3）；另有 GEMM ns_per_mac 参照。CPU 功耗 28W 为标称 PBP（非实测，报告已注明）。

**whatif 实验**（results/whatif_tree.md）：字面 max_tree（N=256）2304 LUT/4088 FF，sum_tree 4846 LUT/9189 FF，vs 整机 702/613 → 串行流式归约的决策依据（报告 §2.4）。

**文献核对状态**（logs/citation_check/）：Electronics 2025 摘要证实 VU37P/7.6×Softmax/<1%；TEA-S 证实 3052µm²/487/0.5GHz/90nm；ReHIT 证实 1.34 GOPS/W/3.97/28nm（注意其标题为 FPGA 实现，工艺口径引用需谨慎）；APCCAS 证实 DSP−75%/LUT−43%；ScienceChina 无摘要可核。**Electronics 的 22654 LUT/128 DSP/50MHz/4.6×GPU/8192-30% 等数字来自资料包正文、未经摘要复核**——报告已标注核对程度，续作者引用时保持该标注。

---

## 5 架构决策与对资料包的有意偏离（⚠ 不要"修正"这些）

报告 §2.4 有完整偏离表，续作者必须先读：
1. **串行流式 max/sum 取代规格中的 log2N 树**：max 仅 1 个 8bit 比较器+8 FF，sum 仅 1 个 25bit 加法器，与 LOAD/EXP 拍重叠，零 cycle 损失；whatif 数据证明树 implementation 贵 10~22 倍。
2. **共享多周期乘法器**（softmax_mul25）：NR 迭代与 requant 分时复用；rm=r−1 表示把舍入折进 DSP C 端口，requant 只剩饱和。
3. **i-exp 9 级流水**（基 4 恢复除法、平方拆部分积、常数乘拆两级、移位拆粗细）——F1 时序修复的产物，6 级版本在 logs/failures/F1 里。
4. credit+FIFO 背压（非全流水 stall）；分布式 RAM in_buf；支持任意长度 N（tlast 提前终止）；cfg 越界保护。
5. 默认 h 运行时可配，但**满足 ≤1 LSB 验收必须选 h=0.25**（面积代价极小：354→358 LUT）。
6. 除零保护 acc=max(acc,65536) 在 safe softmax 下不可达（覆盖率 0 次是正确行为，不是漏测）。
7. `model/golden_model.py` 是资料包未改动副本，轨1 的独立参照——**任何情况下不得修改**（改了就是"TB 与 DUT 同错"）。

---

## 6 后续任务总览

| 优先级 | 任务 | 预估 | 依赖 |
|---|---|---|---|
| P0 | 收尾：README、docx 检查、报告人工审阅要点、（可选）清理大文件 | 0.5~1h | 无 |
| P1 | 加分：online 单 pass softmax（资产齐备，补丁未应用） | 2~4h | P0 完成、备份 |
| P2 | 加分：RMSNorm 复用（未开始，可选） | 4~8h | P1 完成 |
| P3 | 最终全量复跑 + 验收核对 + 提交包 | 1h（ mostly 机器时间） | P1/P2 或决定不做 |

---

## 7 详细任务规划

### P0 收尾（必做）

1. **写 `softmax_proj/README.md`**（报告 §6.4 与 run_all.bat 都引用了它，目前缺失）。内容：环境依赖（Python3+numpy/matplotlib/python-docx、Vivado 2019.2、VIVADO_BIN）；目录树；一键复现命令（`run_all.bat`、`python scripts/run_all.py --skip synth,power`、各分步 .bat）；results/ 文件索引；syn/ 变体说明；固定种子 20261201；已知限制（h=0.5 不达标需 h=0.25、未上板、功耗为估算）。
2. **检查 report.docx 渲染**：打开确认中文字体、表格、9 张图嵌入正常；有问题修 `scripts/md2docx.py` 后重跑 `python scripts/build_report.py`。
3. **报告人工审阅要点**（AI 声明 §6.2 规定作者对内容负责，续作者应提示用户复核）：§1 引用数字与核对程度标注、§2.4 偏离表、§5.4 h 选型结论、§6.1 失败记录与 logs/failures/ 一致性、§6.5 遗留项表述。
4. （可选）清理 `sim/*/stim.txt`、`sim/*/rtl_out.txt`（合计 ~120MB，全部可再生）；**保留** sim.log、results/、logs/failures/、logs/syn_history/、syn/ 报告。

**验收**：README 存在且其中命令可跑；docx 正常打开；报告无占位符（已确认无 {{/TODO）。

### P1 加分项：online 单 pass softmax（base-2 移位 renorm）

**已就绪资产**（Devin 中断前完成）：
- `model/golden_ext.py`：online 定点 golden，**已数值验证**：N=8/64/128/256 × uniform/attn/ascending 全部 worst MAX=0.003906（恰 1.000 LSB）、top-1 100%。设计：Q1.20 guard-bit 表 T20[lo]=round(2^(lo/8)·2^20)（lo∈0..7，值 [1048576,1143480,1246974,1359835,1482910,1617125,1763488,1923097]），29bit 累加器 s20，renorm 用移位，**末尾一次性舍入**回 Q0.16（避免逐次截断偏置）。
- `rtl/softmax_online_acc.v`：累加器模块已写好（fix_online.py 会把它改为共享 LUT 模块版）。
- `scripts/online_eval.py`：误差/cycles 评估脚本。
- `logs/dev_patches/fix_online.py`（17KB，RTL/TB/模型侧补丁）：重写 `softmax_exp_unit.v`（内含新模块 `softmax_exp2_lut` 定义 + EN_ONLINE 路径）；patch `softmax_top.v`（cfg_mode=3、`mode_on`、`acc_sel = mode_on ? on_s20[28:4] : acc`、g_online 例化）；patch `softmax_recip.v`（**LOD 扩展 k=9**，支持 acc 至 2^25−1）；patch TB（mode/iters key 加宽、acc_sel 探针、renorm 覆盖计数）；patch `common.py`（RTL_FILES 加入 online_acc）；patch `softmax_ref.py`（mode 3 → golden_ext trace，名 "online2"）；patch `gen_vectors.py`（gen_online_group，含 all-q=7 定向用例）。
- `logs/dev_patches/fix_online2.py`（5.6KB，脚本侧补丁）：run_regression 加 online 组（EN_ONLINE=1、--trials-online、轨2 参考切到 **FP base-2 softmax**、标签/覆盖合并）；run_synth 加 full_online 变体；make_tables 加 online 行（功耗取 full_online）。

**关键设计事实（务必遵守）**：
- `EN_ONLINE` 参数默认 0 → 默认构建与 MVP **逐位不变**（保护已有全部结果）；online 走独立回归组与独立综合变体。
- 分解：hi=q_x[7:3]、lo=q_x[2:0]；running max 取 hi；新 max 时 `s20 >>= (new_hi−old_hi)`。
- acc 最坏情形：all q_in=7、N=256 → acc≈30.8M > 2^24，LOD 必须 k=9（补丁已含）；单元测试需补 acc>2^24 的定向值（补丁已含）。
- 预期 cycles ≈ 2N+58（N=128 ≈314 vs MVP 451，约 −30%）。
- **轨2 参考必须是 FP base-2 softmax**；golden_ext 输出里 "vs base-e max_abs 0.09~0.35" 是 online 与 PLA 两条算法路线的固有差异，**不是误差**，勿误读。
- 时序风险点：stage-B 的 5bit 桶形移位（29bit）+29bit 加法同拍 @5ns，Devin 估 3.6~4ns；若 WNS<0，把 term 预移位/移位量提前寄存，并作为新失败记录 F5 写入报告。

**执行步骤**：
1. 备份：`rtl/ tb/ scripts/ model/` 复制到 `logs/backup_pre_online/`。
2. 依序应用：`python logs/dev_patches/fix_online.py` → `python logs/dev_patches/fix_online2.py`。补丁用**精确匹配 assert**（每段 old 文本必须恰好出现 1 次）；若 assert 失败说明文件已漂移，需人工 diff 对齐，**不要盲目重试或跳过**。
3. 确认 `softmax_exp2_lut` 模块定义存在（在重写后的 exp_unit 内）；`common.py` RTL_FILES 已含 online_acc。
4. 快速验证：`python scripts/run_regression.py --groups online,n128`（online 组 EN_ONLINE=1；n128 组确认 MVP 模式结果不变）。
5. 全量回归：`python scripts/run_regression.py`（含 online 组；~15 min）。
6. 综合：run_synth.py 跑 full_online 变体（先读脚本确认参数名）@5ns；违例则按上述风险点修 + 记录 F5。
7. `python scripts/online_eval.py` → results/online_eval.md。
8. 报告集成：`build_report.py` 增加 online 数值（cycles/面积/误差，全部从 results 读）；`report_template.md` 新增 §5.7（原理、定点格式、误差表、cycles 对比、面积增量、与 Softermax/TEA-S 单 pass 路线对照）；更新 §6.5（online 从"未完成"移除）；更新摘要。
9. **全量复跑** `python scripts/run_all.py`（RTL 变了，所有结果与报告必须整体刷新；~40 min）。

**验收**：online 组 vs golden_ext bit-exact；轨2（vs FP base-2）MAX≤1 LSB、top-1 100%；MVP 各组结果与 §4 权威数据一致；full_online 综合 MET；报告 §5.7 数字全部脚本生成；新增失败记录（如有）证据齐全。

### P2 加分项：RMSNorm 复用（未开始，可选，时间不够就保持"未完成"声明）

- 目标：cfg_mode=2（当前 reserved），同一数据通路做 RMSNorm：平方和归约 → rsqrt → 乘回。
- 设计草案（Devin 中断前的构思）：复用共享乘法器（其 a 操作数目前固定接 recip 寄存器，**需加操作数 mux**）；rsqrt 用 LOD 种子 + NR（r ← r·(3 − s·r²)/2 的定点化需自行推导位宽与误差预算，或走 1/√s 两步）；输出带符号（Q2.5 量级，需推导饱和范围）；估计新增 ~300 行（recip/top/requant/TB）。
- 必须先写 golden 扩展（独立文件，勿动 golden_model.py）+ 误差论证（vs FP32 RMSNorm），再 RTL。
- 文献支撑：Micromachines 2026（C2f，LOD rsqrt 分解）、MIVE（C1b，统一 SM/LN/RMSNorm 整数引擎）——报告"统一数据通路"故事。
- 流程同 P1：golden → RTL（参数门控 EN_RMSNORM，默认构建不变）→ TB/回归组 → 综合变体 full_rmsnorm → 报告 §5.8 → 全量复跑。

### P3 最终验收与提交（必做）

1. `python scripts/run_all.py` 全流程 `failed steps: none`。
2. 对照 §1 验收清单逐项核对 results/ 实测数字。
3. 课程注记核对：注(4) 报告 §1/§2；注(5) syn/ 时序 MET；注(7) §6.3；注(9) §6.2 **须更新 AI 声明，把续作模型与范围如实加入**；注(10) §6.1 + logs/failures/。
4. 报告终版 md+docx；按 elearning 要求提交 docx（复现包可另 zip：rtl/tb/model/scripts/results/report/README，排除 sim/syn 大文件）。

---

## 8 红线（续作者必须遵守）

1. **不改** `model/golden_model.py` 与 `题13_资料包/` 任何原文件。
2. **不编造数据**：报告数字一律由 build_report.py 从 results/* 填入；重跑后全部刷新；未实测的量（上板功耗、GPU 基线、ASIC）明确标"未做/估算"。
3. 固定随机种子基值 20261201，保证逐位可复现。
4. **保留** logs/failures/、logs/syn_history/、logs/citation_check/（注(9)(10) 与引用核对的证据链）。
5. 不做 §5 所列有意偏离的"修复"；不做完整 Attention/FP32 IEEE-754/BFS/GNN/后端 P&R（范围锁定）。
6. Vivado 并发 ≤2~3 且错峰；长命令给足超时；xsim 参数引号规则见 §3。
7. AI 声明如实覆盖全部参与模型（Devin Claude Fable 5.2 Max + 续作模型），不得 understating。

## 9 快速上手（续作者第一条命令）

```powershell
cd D:\Agent_Projects\xyf_final_proj\softmax_proj
python scripts\run_all.py --skip synth,power    # ~15 min：回归+基线+扫描+表格+图+报告，验证环境与现状
Get-Content results\regression_summary.md -TotalCount 30
Get-Content results\synth_summary.md
```

**建议阅读顺序**：本文档 → `report/report.md`（重点 §2.4 偏离表、§3 微架构、§6）→ `scripts/common.py` → `rtl/softmax_top.v` → `logs/dev_patches/fix_online.py`（P1 前）。
