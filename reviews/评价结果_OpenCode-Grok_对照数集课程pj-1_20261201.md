# 《先进数字集成电路设计》课程作业完成情况评价

- **评价对象**：`xyf_final_proj`（题 13 · Softmax 单算子加速器），以 2026-12-03 工程为准
- **评价依据**：`数集-课程pj-1.docx` 注(3)–(10) 与题目列表；验收细节对照 `题13_资料包/` §1.3
- **评价日期**：2026-12-03（再评，覆盖本文件）
- **评价执行**：OpenCode · Grok
- **存放位置**：仅本路径 `reviews/评价结果_OpenCode-Grok_对照数集课程pj-1_20261201.md`；不要与 `课程pj完成度评价报告_OpenCode-Qwen4MaxPreview.md`、`课程pj完成情况评价_Step5.md` 或其他无模型名的评价混用

本评价未重跑 Vivado。数字取自当次 `results/`、`syn/*/summary.txt`、`report/report.md`、`logs/run_all_final.log`。

相对上一版：报告 §6.2 已补第四阶段 OpenCode · Grok 4.7；2026-12-02 21:41 全量 `run_all` 为 `failed steps: none`；完成方式改为 4 人小组，但 `members.json` 仍全空。根 README 的 online 动态能耗仍写 79 pJ/op。

---

## 0 总评

**等级：优秀。建议分 94/100（非正式）。技术完成度约 95，提交态扣在注(7)。**

题 13（base×1.4）主设计、验证、完整接口时序、加分项 online、失败记录与 AI 声明均已到位。相对上一版：

| 上一版问题 | 当前状态 |
|---|---|
| §6.2 未覆盖 F5 修订阶段 | **已改**。现列 OpenCode（Grok 4.7）：约束修复、验收配置卡、P99/float64 口径、SAIF 纳入 run_all、全量复跑 |
| 封面姓名学号为空 | **未改，且口径变重**。现为 4 人小组，封面与 §6.3 仍是「（填写）」；`report/members.json` 四条均为空字符串 |
| 根 README online 仍写 79 pJ/op | **未改**。报告与 `perf_energy.md` 为向量无关 76 pJ/op；SAIF 动态 0.024 W（约 73 pJ/op） |
| 输入 hold `false_path` | **仍在**，报告说明合格 |
| RMSNorm / 并行度 | **仍未做**，不影响 MVP |

全量复跑证据：`logs/run_all_final.log`，2026-12-02 21:09–21:41，regression / synth / power / whatif / baseline / sweep / online_eval / tables / figs / report 十步 OK。

**不填 `members.json` 就不应上传。** 注(7) 要求注明每位组员的具体贡献；四人全空比上一版「个人完成」更不符合该条。

---

## 1 对照课程注记

注(1)(2) 原文为空，不评。

| 注记 | 再评 | 依据 |
|---|---|---|
| (3) 优化若干指标 | **满足** | 694 LUT / 3 DSP；200 MHz 完整接口 MET（WNS +0.807 ns，输入 delay 缺失 0）；N=128 吞吐 56.6 Melem/s，online 81.8 Melem/s；验收点动态约 97 pJ/op |
| (4) 调研、现状、必要性、方案 | **满足** | 报告 §1–§2；六条路线打分与实测闭环 |
| (5) ×1.2 及以上不强制后端 | **超额** | 12 变体 OOC 综合+布线；`input_delay_missing=0` |
| (6) 提交 elearning | **未体现** | 仓库外动作 |
| (7) 每位组员具体贡献 | **未满足（提交阻断）** | 已改成 4 人小组，但姓名、11 位学号、贡献均为占位。脚本会校验学号，当前 `members.json` 过不了真实提交 |
| (8) 按完成内容评分 | 本文件给 94，不按 ×1.4 折算 | — |
| (9) 声明 AI、禁止编造 | **满足** | 四阶段均已写出；数字由脚本从 `results/` 填入；未测量量标明估算/未做 |
| (10) 真实失败及修复 | **满足** | F1 时序；F5 输入 delay（失效 XDC、warning、修复前 summary） |

题目列表：N 覆盖 8/64/128/256；优化目标为能效与吞吐；§1 论证了为何加速 Softmax。选题对应题 13 关键模块，范围正确。

---

## 2 对照资料包验收清单

| # | 验收项 | 再评 |
|---|---|---|
| 1 | RTL vs golden bit-exact | **通过**。156,505 向量 / 17,725,639 元素，含 online 组 |
| 2 | MAX ≤ 1 LSB，top-1 100% | **验收点通过**。h=0.25：MAX=1.00 LSB。h=0.5（2.44 LSB）、i-exp（1.20 LSB）不作为验收，验收配置卡已写明 |
| 3 | N=8/64/128/256 | **通过** |
| 4 | 综合无违例；资源/频率/功耗 | **目标频点通过**。full @5 ns：WNS +0.807 / WHS +0.091 / 缺失 0 / 694 LUT / 613 FF / 3 DSP。4.0 ns 本次 MET（+0.023 ns），交付频率仍报 200 MHz |
| 5 | CPU 基线 + 已发表工作 | **通过**。CPU 已于 12-02 重测：N=128 numpy 58.5 Melem/s，本设计 56.6（0.97×）；定点复现 15.5（3.7×）。属本机重测波动，报告已跟新数，口径仍声明 28 W 标称为估算 |
| 6 | h/iters 扫描与 Pareto | **通过**。并行度仍未扫 |
| 7 | 真实失败 + 修复 | **通过**。F1–F5 |
| 8 | AI 声明 + 一键复现 | **通过**。声明已含第四阶段；`run_all` 同批次成功 |

P99 ≤ 0.5 LSB 仍是次要目标，N=8/64 未闭合，报告 §4.4 与 §6.5 已定位为 Q0.8 量化，不是 RTL bug。另新增输出和余数吸收的下游修正实验，默认通路仍 bit-exact、top-1 100%。

---

## 3 当前关键数字

| 项 | 当前值 | 核对 |
|---|---|---|
| full @5 ns | WNS +0.807 / WHS +0.091 / 缺失 0 / 694 LUT / 613 FF / 3 DSP | `results/synth_summary.md` |
| full_online @5 ns | WNS +0.389 / WHS +0.032 / 缺失 0 / 912 LUT / 715 FF / 3 DSP | 同上 |
| full_p4p0 @4 ns | WNS +0.023 / MET | 不作为交付频率 |
| 验收点 SAIF | pla_n128_h025：0.125 / 0.022 W | `results/power_saif.md` |
| online 动态 | 向量无关 76 pJ/op（0.025 W）；SAIF 0.024 W ≈ 73 pJ/op | `perf_energy.md`、报告 §5.6 |
| 根 README online | 仍写 **79 pJ/op、12.6 GOPS/W** | 过期，与报告不一致 |
| CPU N=128 numpy | 58.5 Melem/s | `cpu_baseline.md`；摘要 0.97×、1/217 与此一致 |
| 全量 run_all | 2026-12-02 21:41，`failed steps: none` | `logs/run_all_final.log` |

---

## 4 仍存在的问题（按提交风险）

1. **注(7) 四人贡献表全空。** 这是当前唯一硬阻断。填 `softmax_proj/report/members.json`（`name` / 11 位 `sid` / `contrib`），再 `python scripts/build_report.py`。AI 不应代填真实身份。
2. **根目录 `README.md` 能耗过期。** online 动态应改为 76 pJ/op（向量无关）或 73 pJ/op（SAIF），并写明口径。
3. **输入 hold 豁免。** 答辩不要说成「hold 全收敛、无豁免」。
4. **加分上限未到。** RMSNorm、多 PE 未做。
5. **CPU 对比随重测漂移。** 摘要从 0.62× / 1/138 改为 0.97× / 1/217，是 numpy 变慢，不是 FPGA 变快。答辩应说「同机当次实测」，不要把 0.97× 讲成架构突破。

上一版的 §6.2 缺口不再扣分。

---

## 5 建议分（非正式）

| 分项 | 权重 | 分 | 相对上一版 |
|---|---:|---:|---|
| 注(4) 调研与方案 | 20 | 19 | 不变 |
| 注(3) 实现与指标 | 25 | 24 | 不变；hold 豁免与 250 MHz 裕量仍在 |
| 验证与可复现 | 20 | 19 | 同批次 run_all、limitations 分析加分，P99 未闭合不隐瞒 |
| 对比与能效 | 10 | 9 | SAIF 已齐；CPU 重测波动已跟报告 |
| 注(7)(9)(10) | 15 | 14 | 注(9) 已齐（+1）；注(7) 四人空表（−1），净不变 |
| 加分项 | 10 | 9 | online + i-exp + Pareto；缺 RMSNorm / 并行度 |
| **合计** | 100 | **94** | 与上一版同分，结构不同 |

填好四人姓名、学号、具体贡献并重建报告后，建议分 **95**。不填则课程注(7) 本身不成立，不要提交。

---

## 6 提交前只做这两件必须项

1. 编辑 `softmax_proj/report/members.json`，四人均填写姓名、11 位学号、具体贡献（架构 / RTL / 验证 / 实验 / 报告哪一节），运行 `python scripts/build_report.py`。
2. 把根 `README.md` 的 online 79 pJ/op、12.6 GOPS/W 改成与 `results/perf_energy.md` 一致。

不必为再评重跑全流程。当前综合与报告数字已经对齐。
