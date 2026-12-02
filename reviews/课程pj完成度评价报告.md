# 《先进数字集成电路设计》课程项目完成度评价报告（复评 · 第 3 轮）

- **评价对象**：`xyf_final_proj/softmax_proj` —— 题 13「设计大模型相关算法的典型算子加速电路关键模块」（base×1.4），Softmax 单算子加速器（INT8 输入、Q0.8 输出、AXI4-Stream、N=1..256）
- **评价依据**：`数集-课程pj-1.docx`（注记 (1)–(10) 与题目列表通用要求）；`题13_资料包/题目13_项目资料包.docx`（验收清单）
- **评价方法**：`git diff` 逐文件核对第 3 轮变更 + 独立抽查原始证据（全流程日志、回归哈希、综合 summary、docx 成品、脚本代码逻辑、旧数字残留扫描）
- **评价日期**：2026-12-02（第 3 轮，覆盖 12-02 12:12–16:21 的更新；第 1 轮针对 12-01 17:50 交付版，第 2 轮针对 12-01 22:08 评审修订版）
- **评价执行**：OpenCode · Qwen4 Max Preview（AI 辅助评价；所有结论给出可复查路径）
- **输出格式**：按用户要求，本轮仅出具 Markdown，不生成 docx（第 2 轮的旧 docx 已删除，避免版本混淆）

---

## 一、总体结论

**完成度评级：优秀（A）。第 2 轮提出的三项"提交前须修复"问题全部闭环，工程层面已无未闭合的硬性缺陷。**

第 3 轮更新（12-02）做了三件事：

1. **修复一键复现链**（第 2 轮问题 1）：`run_all.py` 的 power 步骤纳入 `run_power.py --variant full_online`；`build_report.py` 对缺失的 SAIF 文件/行改为显式报错并给出补救命令（不再 KeyError）；并于 12-02 12:12–12:58 **完整重跑全流程**，`logs/run_all_final.log` 记录 10 步全 OK、`failed steps: none`，其中 power 步骤同时产出 full（6 负载）与 full_online（1 负载）的 SAIF。
2. **补齐 AI 声明与文档口径**（第 2 轮问题 2、3）：报告 §6.2 新增第四阶段 **OpenCode（Grok 4.7）评审修订**，逐项列明范围/人工复核方式/风险；根 README 能效数字更新为 76 pJ/op / 13.1 GOPS/W（向量无关）并新增 SAIF 行（h=0.25 与 h=0.5 均 0.022 W；online 0.024 W ≈ 73 pJ/op / 13.6 GOPS/W）。
3. **验证完整性加固 + 全量证据刷新**：`run_regression.py` 新增 ① 跑前删除旧 sim.log/rtl_out（崩溃的 xsim 不能被读成 PASS）、② `sim_ok` 要求进程返回码 0 且 TB 判 PASS、③ 回归结束生成 `results/regression_hashes.txt`（33 条 stim/rtl_out/sim.log 的 SHA-256）、④ ROM 系数与 golden 一致性检查（`gen_pla_rom.py --check`）。最终 TB 下全量回归重跑（15:36–15:48），156,505 向量 / 17,725,639 元素仍全 bit-exact；CPU 基线重测并把对比口径如实更新（吞吐比 0.62×→**0.68×**、能耗比 1/138→**1/152**，新数字对本设计更不利，无择优嫌疑）。

剩余事项均为**作者动作**（封面学籍信息、elearning 提交、答辩准备）与**两处轻微措辞问题**（第七节），不影响评级。

## 二、第 2 轮问题闭环核对

| # | 第 2 轮问题 | 本轮状态 | 核验证据 |
|---|---|---|---|
| 1 | run_all 干净运行在 report 步骤 KeyError（online SAIF 未纳入一键流程） | ✅ 闭环 | `run_all.py` power 步骤含 `--variant full_online`；`build_report.py` 三处显式守卫（缺 h025 行/缺 online CSV/缺 online_n128 行 → SystemExit + 补救命令）；`run_all_final.log`（12-02 12:58）power 段含 online_n128 SAIF 0.127/0.024 W、report 段 OK；§6.4 与 softmax_proj/README 写明两条 power 命令 |
| 2 | §6.2 AI 声明未覆盖评审修订阶段 | ✅ 闭环 | §6.2 第四阶段条目（Grok 4.7：F5 修复、验收配置卡、P99/float64 口径、脚本门禁、SAIF 纳入 run_all、扫描表重刷、口径对齐；复核方式=对照 syn/*/summary.txt 与 results/；风险=旧批次数字混入）；根 README 同步四阶段 |
| 3 | 根 README online 能效数字过期（79/12.6） | ✅ 闭环 | 根 README 关键结果表：76 pJ/op / 13.1 GOPS/W（向量无关）+ SAIF 行 73 pJ/op / 13.6 GOPS/W；与 `results/perf_energy.md`、`power_saif_full_online.md` 一致（评价者复算：0.025 W→76.4 pJ、0.024 W→73.4 pJ、0.327 GOPS/0.024 W=13.6） |
| 4 | 封面姓名/学号占位符 | ⚠️ 仍待作者 | 报告封面仍为"（提交前填写）"；`build_report.py` 支持 `REPORT_AUTHOR/REPORT_SID/REPORT_DEPT/REPORT_ADVISOR` 环境变量，且注释明确"学籍信息不在工程里，不代填"——处理方式正确，填写是作者动作 |
| 5 | 全量回归未在最终 TB 下重跑 | ✅ 闭环 | 12-02 15:36–15:48 重跑，`regression_summary.md` 时间戳 15:48:54，规模与结论不变（156,505 / 17,725,639 全 PASS）；sim/top_* 日志全部刷新 |

## 三、第 3 轮新增改进（评价者核验）

| 改进 | 内容 | 核验 |
|---|---|---|
| 回归防假 PASS | `drop_stale` 跑前删旧日志；`sim_ok = (xsim_rc==0) and parse_result` | ✅ 读 `run_regression.py` diff 确认；杜绝"崩溃后读旧 log 当 PASS"的验证完整性漏洞 |
| 原始输出哈希 | `results/regression_hashes.txt`：11 组 × stim/rtl_out/sim.log 共 33 条 SHA-256；注明 sim.log 含时间戳每次会变、stim/rtl_out 种子不变应不变 | ✅ 评价者独立重算 top_n8/n64/n128 的 rtl_out.txt 哈希，**3/3 MATCH** |
| ROM 一致性门禁 | 回归 stage 0 跑 `gen_pla_rom.py --check`（ROM 系数 vs golden） | ✅ `run_all_final.log` 首行 "ROM check: PASS" |
| 证据日志保护 | run_all 部分运行（--only/--skip）写 `run_all_last.log`，不覆盖全流程证据 `run_all_final.log`；失败默认即停（--keep-going 可选） | ✅ 读代码确认；16:21 的 report 重刷确实落在 run_all_last.log |
| 混合时间戳如实披露 | §6.4 明示"当前交付不是同一次 run_all 的单一时间戳"：综合/SAIF 12:31–12:57，回归 15:33–15:50，随后表格重刷；同一套 RTL 与 synth_summary.csv | ✅ 与文件时间戳吻合；披露充分，不构成问题 |
| CPU 基线重测 | N=128 fp32 83.7 Melem/s（前次 91.7）；报告比值更新为 0.68×、1/152；§1.4 量级佐证更新为 11.9 ns/elem ≈ 734 次乘加 | ✅ 复算 56.6/83.7=0.676、83631/552=151.5、11.95/0.0163≈733，全部吻合；数字变差仍如实采用 |
| 全流程重跑 | 12-02 12:12–12:58：regression→synth（12 变体，含 pla_h1 首跑失败自动重试成功，F2 机制生效）→power（full 6 负载 + online 1 负载）→whatif→baseline→sweep→online_eval→tables→figs→report，`failed steps: none` | ✅ 逐段读 `run_all_final.log`；综合数字与第 2 轮完全一致（0.807/0.389/0.023 等），可复现性得到第二次独立运行证实 |

## 四、课程要求逐项评价（第 3 轮）

| 条款 | 评价 | 说明 |
|---|---|---|
| 选题（题 13，base×1.4）/ 向量≥8 / 能效性能目标 / 加速必要性 | ✅ | 同前两轮，无变化 |
| 注 (3) 优化若干指标 | ✅ | 完整接口约束 200 MHz MET（WNS +0.807）、694 LUT/3 DSP、验收点 97 pJ/op、online 73 pJ/op（SAIF）、帧周期 −30.8% |
| 注 (4) 文献调研/现状/方案依据 | ✅（有保留） | 16 参考文献 + 五路线综述 + 六候选打分；部分正文数字仍仅核对到摘要级（已如实标注） |
| 注 (5) 后端（×1.4 不强制） | ✅ 超出 | 12 变体布线 + 完整接口时序收敛 + 7 个 SAIF 负载；4 ns（250 MHz）探索收敛但不作交付频率 |
| 注 (6) 提交 elearning | ⚠️ 待作者 | report.docx（12-02 16:21，216 段/31 表/9 图，与 md 同步）就绪；**封面学籍信息须先填写** |
| 注 (7) 贡献说明 | ✅ | §6.3 只列作者实际工作；个人完成口径 |
| 注 (9) AI 声明 + 解释/复现/批判 | ✅ | 四阶段声明齐全；一键复现链闭环且经全流程重跑证实；哈希/门禁/ROM 检查强化"能复现"；F1/F5、偏差表、P99 披露、基线重测变差仍采用等体现"能批判"；旧数字残留扫描干净（0.809/0.326 仅出现在 F5 历史叙述中） |
| 注 (10) ≥1 真实失败+修复 | ✅ 超出 | F1–F5 五类，原始日志齐全；本轮 pla_h1 首跑失败→重试成功亦有日志（F2 机制实战生效） |

**题 13 验收清单 8 项：全部 ✅**（第 2 轮唯一悬置的第 8 项"AI 声明 + 一键复现"本轮闭环）。精度项按验收配置卡（h=0.25、iters=4）：MAX 1.00 LSB、top-1 100%；P99≤0.5 LSB 次要目标 N=8/64 未闭合（已如实披露，不影响主指标）。

## 五、评价者独立抽查记录（第 3 轮）

| 核查项 | 方法 | 结果 |
|---|---|---|
| 全流程证据 | 读 `logs/run_all_final.log`（12-02 12:58，含各步内嵌日志） | ✅ 10 步 OK，failed steps: none；回归 156,505 全 PASS；12 变体数字与 synth_summary 一致；power 含 online |
| 回归哈希 | 独立重算 3 个 rtl_out.txt 的 SHA-256 vs `regression_hashes.txt` | ✅ 3/3 MATCH（33 条哈希在案） |
| 回归刷新 | 读 `regression_summary.md`（15:48:54）与 sim/top_* 时间戳 | ✅ 最终 TB 下重跑，规模/结论不变 |
| 复现链代码 | 读 run_all.py / run_power.py / build_report.py 当前版本 | ✅ power 双变体；缺失守卫显式报错；学籍环境变量不代填 |
| 旧数字残留 | 对 report.md 扫描 0.809/0.326/695/914/732/79 pJ/12.6/0.62/1/138/687 | ✅ 仅 F5 历史叙述与无关数值（如 0.00914 误差）命中，无过期结论数字 |
| docx 同步 | python-docx 解析 report.docx（16:21） | ✅ 含 Grok 4.7 声明、0.68×、1/152、regression_hashes、2026-12-02、734 |
| CPU 比值复算 | 56.6/83.7、83631/552、11.95/0.0163 | ✅ 0.68×、1/152、≈734，与报告一致 |
| 综合一致性 | run_all_final.log 12 变体行 vs 第 2 轮 syn/*/summary.txt | ✅ 完全一致（两次独立运行同结果） |

## 六、主要优点（累积）

1. 验证深度与完整性：双轨 + 单元穷举 + 门级 + Python 复核 + **哈希存证 + 防假 PASS 门禁 + ROM 一致性检查**，1,772 万元素零错误，且两次独立全量运行结果一致。
2. 学术诚实：不达标配置、P99 未闭合、float64 口径、混合时间戳、CPU 基线重测变差仍采用、功耗"估算非上板"反复声明、AI 四阶段全声明。
3. 可复现性闭环：一键 run_all（含 online SAIF）经全流程重跑证实；缺失依赖显式报错并给补救命令；部分运行不污染全流程证据日志。
4. 失败记录范本：F1–F5 含发现→根因→修复→门禁→重跑全链路；F5（约束静默丢弃）与 F2（并发竞争，本轮实战重试成功）均为高质量注 (10) 素材。
5. 设计决策有实验背书（whatif 归约树、h/iters Pareto、共享乘法器），online 加分项实测 −30.8% 帧周期。

## 七、剩余问题与建议（均为轻微/作者动作）

| # | 问题 | 性质 | 建议 |
|---|---|---|---|
| 1 | 封面姓名/学号/院系/指导教师仍为占位符 | 提交前必填（作者动作） | 设 `REPORT_AUTHOR` 等环境变量后 `python scripts/build_report.py` 重建，再提交 elearning |
| 2 | `softmax_proj/README.md` 注意事项第 3 条口径回退："已有 SAIF 负载是 h=0.5，不是验收工作点 h=0.25；online 功耗是向量无关估算" | 本轮新发现的文档不一致（第 2 轮该条曾正确） | 与现状矛盾：`power_saif.md` 已含 pla_n128_h025、`power_saif_full_online.md` 已存在，根 README 与报告 §5.3/§5.6 均已更新。改回"h=0.5、验收点 h=0.25 与 online 均有布线后 SAIF"口径 |
| 3 | 报告 §6.2 引导句"项目后续经历**两个**接续阶段"，实际列了三个阶段（Hydrogen / Qwen4 / Grok 4.7） | 措辞小瑕疵 | 改"三个"（report_template.md 同步） |
| 4 | 交付为混合时间戳（综合 12:31–12:57 / 回归 15:33–15:50 / 表格报告 16:20–16:21） | 已如实披露，可接受 | 有余力可在提交前再跑一次完整 `run_all.bat`（约 45–50 分钟）得到单一时间戳交付；非必须 |
| 5 | RMSNorm 未做、无上板/GPU/ASIC、CPU 功耗标称、部分文献仅核对到摘要级、P99 次要目标 N=8/64 未闭合 | 已声明的既有局限 | 维持前两轮评价；答辩前通读 Electronics 2025 与 TEA-S 引言 |
| 6 | AI 承担大部分实现（四阶段） | 注 (9) 答辩风险 | 作者须能讲清 F1/F5、验收工作点、online renorm、哈希与防假 PASS 机制，并现场运行 `run_regression.bat` |

## 八、关键实测数据速览（第 3 轮，均经抽查溯源）

| 指标 | 两遍主设计（full） | online 单 pass（full_online） |
|---|---|---|
| 时序 @200 MHz（输入/输出 delay 缺失 0） | MET，WNS +0.807 ns，WHS +0.091 ns | MET，WNS +0.389 ns，WHS +0.032 ns |
| Fmax 探索 | 4.0 ns MET（+0.023 ns，250 MHz，不作交付频率） | — |
| 资源 | 694 LUT / 613 FF / 3 DSP / 0 BRAM | 912 LUT / 715 FF / 3 DSP |
| N=128 帧周期 / 吞吐 | 452 拍 / 56.6 Melem/s | 313 拍（−30.8%）/ 81.8 Melem/s |
| 功耗（Vivado 估算，非上板） | 向量无关 0.125/0.022 W；SAIF（h=0.5 与 h=0.25）0.125/0.022 W | 向量无关 0.128/0.025 W；SAIF 0.127/0.024 W（2201/2224） |
| 动态能效 | 97 pJ/op / 10.3 GOPS/W | 76 pJ/op / 13.1 GOPS/W（向量无关）；73 pJ/op / 13.6 GOPS/W（SAIF） |
| vs CPU（N=128，重测基线 83.7 Melem/s） | 吞吐 0.68×；总能耗约 1/152（CPU 功耗标称 28 W） | — |
| 精度（验收点 h=0.25、iters=4） | MAX 1.00 LSB，top-1 100% | vs FP base-2：MAX 1.00 LSB，top-1 100% |
| 验证 | 156,505 向量 / 17,725,639 元素 bit-exact（12-02 重跑）；门级 1,140+120 帧 PASS；33 条原始输出哈希 | 同左 |

---

本评价报告基于工程内可复查的文件证据出具；评价者未重新运行仿真/综合，抽查方式为读取既有工具原始输出、独立重算哈希与比值、核对脚本代码逻辑。三轮评价中已被取代的结论以本轮为准。按用户要求本轮仅出具 Markdown。
