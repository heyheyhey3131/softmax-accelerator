# 《先进数字集成电路设计》课程项目完成情况评价报告（Step5 更新版）

## 题 13：大模型典型算子加速——INT8 定点 Softmax 加速器（base×1.4）

| 项目 | 内容 |
|---|---|
| 评价日期 | 2026-12-03 |
| 评价对象 | `D:\Agent_Projects\xyf_final_proj\softmax_proj` |
| 评价基线 | Git 提交 `46d73a7` 及当前工作树；工程源码工作区干净，仅评价文档未跟踪 |
| 评价依据 | `数集-课程pj-1.docx`、`题13_资料包\题目13_项目资料包.docx`、当前 RTL/TB/脚本/结果/报告/日志 |
| 评价方式 | 文件审查、结果交叉核对、日志与脚本检查、关键文献抽查；本次未独立复跑全量 Vivado 流程 |
| 评价执行 | Step5（stepfun / step-5） |
| 复核说明 | 重点复查上一轮遗留的一键复现、旧 SAIF/日志、扫描表与 Pareto 同步、4 人封面、P99/输出和口径及脚本门禁 |
| 评价性质 | 工程完成度评价，不是课程官方评分，也不替代答辩评审 |

## 1. 综合评价结论

**综合评分：90 / 100；等级：良好偏上；结论：技术主线和同批次证据已基本闭环，完成 3 个提交阻断项后建议提交。**

相比上一轮，本轮更新解决了最重要的工程收尾问题：

- `run_all.py` 已同时生成 full 与 full_online SAIF，干净 checkout 不再缺关键文件；
- 回归、综合、功耗、扫描、图表和报告已有 2026-12-02 21:xx 的同批次完整日志；
- full 的 6 个 SAIF 负载和 online SAIF 均已在当前网表上重跑，7 组门级负载共 1,260 帧、96,960 个元素零差异；
- 扫描表、Pareto 图和报告面积已统一为 353/356/358/379；
- 新增 `analyze_limitations.py` 并纳入 `run_all.py`，对 P99、h=0.5 验收口径和输出和余数吸收给出了根因与可验证修正；
- 报告已改为 4 人小组结构，docx 为 38 页、35 表、9 图，静态目录、页码和元数据基本完善。

但当前仍有 3 个提交阻断级问题：

1. **4 人成员信息全部为空**：`report/members.json` 中姓名、学号、贡献均为空，封面和 §6.3 仍是占位符，直接关系课程注(7)。
2. **根 README 仍使用旧 online 能效**：仍写 79 pJ/op、12.6 GOPS/W，与当前向量无关口径 76 pJ/op、13.1 GOPS/W 及 SAIF 口径 73 pJ/op、约 13.6 GOPS/W 不一致。
3. **limitations 未进入最终全流程日志**：代码已纳入 `run_all.py`，但 `run_all_final.log` 仍停留在 2026-12-02 21:41，不包含 limitations；当前报告又是 2026-12-03 15:xx 直接重建，证据链尚未完全同批次。

因此，本轮评价为“技术完成度较高、提交就绪度仍差最后一步”，不建议在未处理上述三项前直接打包。

## 2. 本轮更新范围

主要提交包括：

- `82466ea`：F5 输入约束修复、脚本门禁、全量 run_all 同批次、报告口径对齐、静态目录与元数据、证据纳入 Git；
- `3d5d272`：封面改为 4 人小组版式，逐人贡献表，11 位学号校验；
- `eb4b986`：正文改小四 12 pt，成员/贡献改由 `report/members.json` 读取；
- `46d73a7`：忽略 Office 临时锁文件。

此外，RTL、golden 和 TB 主体未再修改；新增的局限性分析只读取 golden 并生成分析结果，不改变 bit-exact 数据通路。

## 3. 评价口径与方法

本报告按以下优先级判断完成度：

1. `数集-课程pj-1.docx` 中的课程硬性要求；
2. `题13_资料包\题目13_项目资料包.docx` 中针对题 13 的验收清单与建议；
3. 当前工程中的 RTL、TB、脚本、`results/`、`syn/`、`logs/` 和 `report/` 实际内容；
4. `README.md` 与 `HANDOFF.md` 中的自述仅作为线索，不单独作为验收证据。

证据分为三类：

- **实测/工具输出证据**：Vivado 时序/资源/功耗报告、xsim 回归日志、SAIF 文件、脚本汇总结果；
- **交叉一致性证据**：`results/` 汇总与报告数字、日志时间、RTL 变体之间的对应关系；
- **声明类证据**：README、报告中的复现说明、AI 声明、个人贡献说明等，需要作者人工复核。

本次评价未重新执行约 40 分钟的全量 `run_all.py`，因此“可复现”结论基于脚本完整性、历史日志和结果一致性，而不是洁净环境下的独立复跑。

## 4. 上轮问题闭环情况

| 上轮问题 | 本轮状态 | 复核证据 |
|---|---|---|
| `run_all.py` 不生成 full_online SAIF | **已修复** | power 步骤依次执行 `run_power.py` 与 `run_power.py --variant full_online`；关键文件均已跟踪 |
| full 旧 SAIF 行未刷新 | **已修复** | 6 个 full 负载和 1 个 online 负载的 SAIF 时间均晚于当前网表/DCP，哈希新鲜度检查通过 |
| final/synth/power 日志不同批次 | **主流程已修复** | 2026-12-02 21:09–21:41 的回归、综合、功耗、扫描、图表、报告为同一轮次 |
| 扫描表/Pareto 使用旧面积 | **已修复** | sweep、Pareto、报告、synth CSV 均为 353/356/358/379 |
| 根 README 旧能效 | **未修复** | 仍为 79 pJ/op、12.6 GOPS/W；当前 results 为 76/13.1，SAIF 为 73/约13.6 |
| 封面身份占位 | **结构已改，内容未填** | 4 行姓名/学号和逐人贡献表已存在，但 `members.json` 四项均为空 |
| P99/float64 口径不清 | **已修复** | 报告明确 float64 参照、P99 在 N=8/64 未闭合及主验收口径 |
| 输出和偏差未分析 | **已补充分析** | `analyze_limitations.py` 验证余数吸收，默认 RTL/golden 不改 |
| limitations 未纳入 run_all | **代码已纳入，日志未闭环** | `run_all.py` 已含 limitations 步骤，但 final 日志无该步骤 |
| 脚本门禁不足 | **部分改善** | 综合/回归/功耗已加强返回码与新鲜度检查，但任意 CRITICAL WARNING、负 slack、sweep/whatif 门禁仍不完整 |
| 报告陈旧文字 | **部分修复** | online 过期描述、拆列、文件数已修复；仍有“5 种负载”、p4p0 旧结论和“0 ps 违例”等文字 |

## 5. 评分表

| 评价维度 | 权重 | 得分 | 加权分 | 主要依据 |
|---|---:|---:|---:|---|
| 选题与需求覆盖 | 10 | 10 | 10 | 题 13 方向准确，N≥8、优化目标、加速必要性均落实 |
| 文献现状与方案论证 | 15 | 14 | 14 | 现状回顾、候选方案和必要性论证完整；部分文献数值仍需作者逐项核对 |
| RTL 架构与实现 | 20 | 18 | 18 | 模块完整、可综合、支持多模式；未做形式 lint/CDC/RDC，部分架构偏离需答辩解释 |
| 功能与数值验证 | 20 | 19 | 19 | 新全量回归 156,505 向量零差异、33/33 哈希匹配；P99 根因已定位但 N=8/64 指标仍未全达 |
| 综合时序与性能能效 | 15 | 14 | 14 | 12 个主变体输入/输出 delay 缺失 0，200 MHz MET；h=0.25/online 有 SAIF，但未上板且输入 hold 被 false path 豁免 |
| 复现与工程证据 | 10 | 8 | 8 | 主流程同批次、产物纳 Git、一键入口完整；limitations 未进 final，脚本门禁仍有缺口 |
| 报告规范与学术诚信 | 10 | 7 | 7 | 报告结构和数据再生成一致；但成员信息为空、根 README 过期、少量陈旧文字和绝对化表述 |
| **合计** | **100** | — | **90** | **良好偏上，完成提交阻断项后建议提交** |

> 评分用于说明完成度与风险，不代表教师最终给分。

## 6. 课程要求逐项对照

| 序号 | 要求 | 状态 | 证据与说明 |
|---:|---|---|---|
| 1 | 注(4)：文献调研、领域现状回顾、方案选择依据 | 满足 | 报告第 1、2 节包含 Transformer/Softmax 背景、加速必要性、候选路线对比和选型理由 |
| 2 | 注(4)：面向应用题目需论证算子加速必要性 | 满足 | 报告从长序列注意力、归约/超越函数、memory-bound 和面积权重等角度论证 |
| 3 | 题 13：大模型相关算法典型算子加速关键模块 | 满足 | 实现 Softmax 单算子加速器，范围聚焦，未膨胀为完整 Attention |
| 4 | 向量长度不小于 8 | 满足 | RTL 支持 N=1..256，回归覆盖 N=8/64/128/256 及任意长度边界 |
| 5 | 明确性能或能效优化目标 | 满足 | 报告 cycles/vector、吞吐、pJ/op、GOPS/W，并给出 online 相对两遍方案的改善 |
| 6 | RTL 与 golden 全用例 bit-exact | 满足 | 2026-12-02 新回归 156,505 向量 / 17,725,639 元素全 bit-exact，33/33 文件哈希匹配 |
| 7 | MAX≤1 LSB、top-1=100%；资料包 P99 目标≤0.5 LSB | 主口径满足，P99 未完全闭合 | h=0.25/0.125 与 online 达到 MAX 1.00 LSB、top-1 100%；N=8/64 的 P99 未全达，根因和边界已披露 |
| 8 | 综合无时序违例 | 满足 | 12 个主变体输入/输出 delay 缺失 0；full/full_online @5 ns MET；4 ns MET 但裕量仅 23 ps |
| 9 | 资源/频率/功耗有实测或估算 | 满足 | 当前网表 7 组 SAIF、1,260 帧门级验证；未上板，报告明确为 Vivado 估算 |
| 10 | 至少一条 CPU 基线和一条已发表工作对照 | 满足 | `results/cpu_baseline.*`、`results/compare.md` 及文献核对记录存在 |
| 11 | h/iters 扫描表与 Pareto 图 | 满足 | 扫描表、Pareto、报告与综合 CSV 面积已统一 |
| 12 | 注(10)：至少一次真实工具失败及修复 | 满足且突出 | F1–F5 均有日志与修复证据；F5 直接记录输入 delay 约束失败与修复 |
| 13 | 注(9)：声明 AI 使用范围，禁止编造数据 | 满足 | 四阶段 AI 声明具体，报告数字由脚本回填；作者仍需承担解释责任 |
| 14 | 注(7)：注明每位组员具体贡献 | **未满足，P0** | 4 人结构已建立，但姓名、学号、贡献全部为空，封面和 §6.3 仍为占位符 |
| 15 | 一键复现脚本 | 基本满足 | full/full_online SAIF 已纳入 run_all；但 limitations 未进入 final，部分脚本门禁仍偏弱 |
| 16 | 提交课程设计报告 | 文档基本就绪 | docx 38 页、35 表、9 图；成员信息、根 README 和少量报告文字仍需收尾 |
| 17 | 注(5)：base×1.2 及以上不强制后端 | 超出要求 | 已完成 OOC 实现与布局布线，12 个主变体重新约束；未做 ASIC 后端签核和上板实测 |
| 18 | 资料包加分项：RMSNorm 复用 | 未做 | 可选加分项，不影响主任务验收；报告已明确未实现 |

## 7. 关键更新证据

### 7.1 回归与门级验证

- 新全量回归时间：2026-12-02 20:54–21:09，晚于 TB 默认 h=0.25 修改；
- 结果：**156,505 向量 / 17,725,639 元素全 bit-exact**；
- `regression_hashes.txt`：33 条记录、33 个唯一哈希、33/33 匹配；
- 单元测试：exp 20,520 条、recip 13,104 条、multiplier 20,003 条，均零错误；
- 门级 7 组负载：**1,260 帧、96,960 个元素，bad=0、missing=0**；
- 主设计 golden 与资料包原件 SHA-256 仍一致。

### 7.2 综合与时序

| 变体 | 约束 | WNS / WHS | LUT / FF / DSP | 输入/输出 delay 缺失 | 结论 |
|---|---:|---:|---|---:|---|
| full | 5 ns | +0.807 / +0.091 ns | 694 / 613 / 3 | 0 / 0 | MET |
| full_online | 5 ns | +0.389 / +0.032 ns | 912 / 715 / 3 | 0 / 0 | MET |
| full_p4p0 | 4 ns | +0.023 / +0.015 ns | 703 / 664 / 3 | 0 / 0 | MET，裕量很小 |
| pla_h0p25 | 5 ns | +0.787 / +0.078 ns | 358 / 386 / 3 | 0 / 0 | MET |
| iexp | 5 ns | +0.626 / +0.077 ns | 521 / 493 / 2 | 0 / 0 | MET |

- 12 个主变体当前正式日志均为 0 CRITICAL WARNING、0 ERROR；
- 3.5/3.0 ns 和禁 DSP 变体仍违例，属于设计空间边界；
- 输入 hold 使用 `set_false_path -hold`，因此 WHS 证明内部/输出 hold，不证明真实板级输入 hold。

### 7.3 SAIF 与能效口径

| 负载 | 总/动态/静态功耗 | 动态 pJ/op | 状态 |
|---|---|---:|---|
| `pla_n128_h025` | 0.125 / 0.022 / 0.103 W | 97 | PASS |
| `online_n128` | 0.127 / 0.024 / 0.103 W | 73 | PASS |

需要区分 online 的两种口径：

- SAIF：动态 0.024 W，折合 **73 pJ/op、约 13.6 GOPS/W**；
- 向量无关估算：动态 0.025 W，折合 **76 pJ/op、13.1 GOPS/W**；
- 根 README 仍写旧的 **79 pJ/op、12.6 GOPS/W**，需要同步。

### 7.4 局限性分析

- `analyze_limitations.py` 已读取 golden 生成 `results/limitations.md/csv`，未修改 RTL/golden；
- h=0.25 全部 N/分布 MAX≈1.00 LSB、top-1=100%；
- P99 在 N=8 为 0.75–0.97 LSB、N=64 为 0.50–0.51 LSB，N=128/256 小于 0.50 LSB；
- 余数吸收后严格归一比例为 82.20%–99.95%，top-1 保持率 96.61%–100%，默认 bit-exact 通路不启用该修正；
- 结论合理，但“这使输出和严格为 1”应限定为“未被饱和截断时”。

### 7.5 报告与再生成

- `build_report.collect()+render()` 与当前 `report.md` 逐字符一致，229 个键值；
- `report.docx` 可打开，38 页、283 个正文段落、35 表、9 图；
- 35 个 Markdown 表与 35 个 docx 表逐格一致，9 张图全部嵌入；
- 静态目录已生成，但目录条目没有页码；页脚页码正常；
- docx 元数据时间已更新，但 author 仍为 `python-docx`，原因是 `members.json` 为空；
- 报告仍残留“5 种负载”“该裕量路径不再收敛”“0 ps 违例”等陈旧文字。

## 8. 主要优点

1. **主流程证据链已基本同批次**：回归、综合、功耗、扫描、图表和报告均在 2026-12-02 21:xx 完成。
2. **一键复现完整性提升**：full/full_online SAIF 已纳入 run_all，关键产物已进入 Git。
3. **验证与哈希证据扎实**：新回归、33/33 哈希、7 组门级负载零差异。
4. **精度局限管理成熟**：没有为追求指标修改 golden，而是明确验收工作点、定位 P99 根因并验证下游余数修正。
5. **报告版式与数据一致性改善**：面积统一、docx 表图一致、静态目录和页码域已加入。
6. **失败记录完整**：F5 作为真实工具失败与修复案例，显著增强注(10)的证据链。

## 9. 不足与风险

| 级别 | 问题 | 影响 | 建议 |
|---|---|---|---|
| P0 必改 | `members.json` 4 人姓名、学号、贡献全空 | 直接不满足注(7)，封面和 §6.3 无法提交 | 填写 4 人信息，将空字段/学号非法改为 fail-fast，重建报告 |
| P0 必改 | 根 README online 能效仍为旧值 | 与 results 和子 README 冲突 | 更新为向量无关 76 pJ/op、13.1 GOPS/W，并注明 SAIF 73 pJ/op、约13.6 GOPS/W |
| P0 必改 | limitations 未进入 final，当前报告与 final/last 不同代 | 无法证明当前报告由完整 run_all 同批次生成 | 用当前脚本完整跑一次 `run_all.py`，刷新 final/last/report 日志 |
| P1 | 报告残留“5 种负载”、p4p0“不再收敛”、“0 ps 违例” | 与当前 6 种负载、p4p0 MET 事实矛盾 | 修改模板并重建报告 |
| P1 | 部分脚本门禁仍不完整 | 未来可能出现假 PASS 或混合版本 | power 扫描任意 CRITICAL WARNING；synth 对必过变体负 slack 失败；sweep/whatif 检查返回码；build_report 缺 SAIF 时失败 |
| P1 | 静态目录无页码 | 导航和正式版式略打折 | 使用 Word TOC 域或在静态目录中补页码 |
| P1 | 余数吸收“严格为 1”表述绝对化 | 与实测 82–100% 比例冲突 | 改为“未被饱和截断时可使输出和为 1；实测 82–100%” |
| P2 | 输入 hold false path、未上板、无 GPU/ASIC 基线 | 不能证明板级接口 hold/功耗 | 答辩中明确 OOC 与估算口径 |
| P2 | P99≤0.5 LSB 在 N=8/64 未闭合 | 资料包次要目标未完全满足 | 保留披露；若冲高分可提高输出位宽或改进量化策略 |
| P2 | “全部实测”“Pareto 前沿只有 PLA”等措辞偏强 | 可能引起误解 | 改为“工具实测/综合估算”“误差—面积前沿” |
| P2 | RMSNorm 未实现 | 少一个加分项 | 不影响主任务；不要为加分破坏当前稳定版本 |

## 10. 提交前检查清单

- [ ] 填写 `report/members.json` 的 4 人姓名、11 位学号和具体贡献。
- [ ] 将成员数、空字段、学号非法改为 fail-fast，避免占位报告被生成。
- [ ] 更新根 README 的 online 能效与 h=0.25 SAIF 说明。
- [ ] 修正报告模板中的“5 种负载”、p4p0 旧结论和“0 ps 违例”。
- [ ] 将余数吸收表述改为“未被饱和截断时可使输出和为 1；实测 82–100%”。
- [ ] 用当前脚本完整运行一次 `run_all.py`，确保 limitations 进入 `run_all_final.log`。
- [ ] 确认 final/last/report 日志对应当前报告，不再停留在 61,614 字符旧版本。
- [ ] 补齐 power/synth/sweep/whatif/build_report 的关键失败门禁。
- [ ] 打开 `report.docx`，检查 4 人封面、逐人贡献、静态目录、页码、35 表和 9 张图。
- [ ] 准备答辩说明：F5 输入约束、h=0.25 验收口径、P99 根因、online SAIF 与向量无关估算区别。

## 11. 最终意见

**技术主线已经达到较完整的课程提交状态，但当前版本仍有 3 个提交阻断项，不建议直接打包。** 完成 4 人成员信息、根 README 口径和包含 limitations 的最终全流程日志后，工程即可具备较完整的提交条件。脚本门禁和报告陈旧文字属于建议同步修正项；处理完成后，预计可达到 95–97 分档。

## 附录 A：主要证据文件索引

| 证据 | 路径 |
|---|---|
| 课程任务书 | `数集-课程pj-1.docx` |
| 题 13 资料包 | `题13_资料包\题目13_项目资料包.docx` |
| 最终报告 | `softmax_proj/report/report.docx`、`softmax_proj/report/report.md` |
| 成员信息 | `softmax_proj/report/members.json` |
| 回归汇总与哈希 | `softmax_proj/results/regression_summary.md`、`regression_hashes.txt` |
| 综合汇总 | `softmax_proj/results/synth_summary.md`、`synth_summary.csv` |
| 输入时序证据 | `softmax_proj/syn/full/summary.txt`、`syn/full/check_timing.rpt`、`syn/full/timing_route.rpt` |
| F5 失败与修复 | `softmax_proj/logs/failures/F5_input_delay_xdc/` |
| h=0.25 SAIF | `softmax_proj/results/power_saif.csv`、`softmax_proj/sim/gate_full/pla_n128_h025_*` |
| online SAIF | `softmax_proj/results/power_saif_full_online.csv`、`softmax_proj/sim/gate_full_online/` |
| 局限性分析 | `softmax_proj/results/limitations.md`、`softmax_proj/scripts/analyze_limitations.py` |
| 性能能效 | `softmax_proj/results/perf_energy.md` |
| 设计空间扫描 | `softmax_proj/results/sweep_summary.md`、`softmax_proj/report/figs/fig_pareto.png` |
| 全流程日志 | `softmax_proj/logs/run_all_final.log`、`softmax_proj/logs/run_all_last.log` |
| 一键复现 | `softmax_proj/run_all.bat`、`softmax_proj/scripts/run_all.py` |
| 开发过程档案 | `HANDOFF.md` |
