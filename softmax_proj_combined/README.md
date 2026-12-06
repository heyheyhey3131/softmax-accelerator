# 题 13 Softmax 加速器（`softmax_proj_combined` — 基线验收 + v2 协同升级合并版）

面向 Transformer 注意力的定点 Softmax 单算子加速器（《先进数字集成电路设计》课程设计第 13 题，base×1.4）：INT8 输入（缩放 `S=1/8`）、向量长度 `N=1..256` 运行时可配、safe softmax、Q0.8 输出、AXI4-Stream 接口。

本合并工程整合了两个源工程中经独立核查确认的优势部分，并在**同一台本机环境（Vivado 2019.2、`xc7z020clg400-1`）下完成了全流程单批次重跑验证**：

- **保留自原工程（`softmax_proj`）的验收基线与工程规范**：
  1. 未改动 `model/golden_model.py`（与 `题13_资料包/golden_model.py` SHA-256 逐字节一致），默认模式（PLA / `i-exp` / LOD 4 步 NR / base-2 online）保持 100% bit-exact；
  2. 完整未缩水回归规模（`--trials-default 2000`, `--trials-other 1000`, `--trials-mixed 1500`, `--trials-variant 200`, `--trials-online 1000`, `--trials-v2 400`），覆盖全部基线 + v2 组与对抗边界向量，输出完整 SHA-256 哈希清单；
  3. 严格 P0-2 时序与 Fmax 口径（布线后分列 OOC 全接口 WNS、片内 `reg-to-reg` WNS、总/非输出违例端点，**不对违例变体用 `1/(T-WNS)` 外推 Fmax**，明确标注 OOC 输入 Hold 豁免边界）；
  4. 完整 11 步 `run_all.py` 同批次执行、脚本 fail-fast 门禁、清洁报告标题层级与全历史失败档案（F0–F6）。
- **引入自升级分支（`softmax_proj_branch`）的经核查核心硬件创新**：
  1. **95 项直查 Exp LUT（`rtl/softmax_exp_lut.v`）**：0 DSP、2 拍流水，与 `golden_model.exp_pla_int(h=0.125)` 全域 256 点 0 误差一致，彻底消除 `h=0.25` 合法输入超 1 LSB 反例，整机 DSP 由 3 降至 2；
  2. **64×16-bit 无减法种子表 + 1~2 步 NR 倒数（`rtl/softmax_recip.v`, `USE_SEED_LUT=1`）**：`floor(log2)` 译码无 `lo16` 或树、256 倍数右端点向下取整使 `({seed_hi, 8'hFF} >> sh) == r0 - 1` 零减法器单拍生成初值，33,488,896 全分母穷举 0 下溢/0 溢出，`iters=2`（22 拍）最坏相对误差 `3.046e-5`（优于原 4 步 LOD），`iters=1`（12 拍）最坏 `2.521e-4`；
  3. **自然底单遍 Online Softmax（`rtl/softmax_online_nat.v`, `EN_ONLINE=2`）**：`e^(q/8) = 2^k · M` 单口 `256×26-bit` ROM（LOAD/OUT 复用，`0.5 BRAM`），无需上游缩放或微调即可直接对自然底 FP64 Softmax 保持 `MAX ≤ 1 LSB`，`N=128` 帧周期降至 `295` 拍（2NR）/ `285` 拍（1NR）；
  4. **全模式 Attention Mask 数据通路（`EN_MASK=1`）**：`s_axis_tuser` + 9-bit `in_buf` + `any_valid` 全屏蔽行除零保护，覆盖 PLA / `i-exp` / 直查 LUT / 自然底 Online 全四条路线。

---

## 环境依赖

- **操作系统**：Windows（PowerShell / CMD）
- **Python 3.12+**：`numpy`、`matplotlib`、`python-docx`
- **Vivado 2019.2**（含 `xsim` 与综合/实现工具链）：默认 `D:\Applications\Xilinx\Vivado\2019.2\bin`，可用 `VIVADO_BIN` 覆盖
- **目标器件**：默认 `xc7z020clg400-1`（Zynq-7020 WebPACK），可用 `FPGA_PART` 覆盖

---

## 一键复现命令

在 `softmax_proj_combined/` 目录下运行（随机种子基值固定为 `20261201`）：

```powershell
# 一键全流程（回归 → 20 变体综合实现 → 7 网表 22 负载 SAIF → whatif → CPU 基线 → 扫参 → online 评估 → 边界与 O=PV → 表格/图 → 报告）
.\run_all.bat
# 或等价命令：
python scripts/run_all.py

# 分步执行
.\run_regression.bat                 # 全量仿真回归（3 单元测试 + 15 顶层组）
.\run_synth.bat --all                # 全 20 变体 Vivado OOC 综合+实现
.\run_sweep.bat                      # 设计空间扫描 + RTL 关键点复核 + Pareto 图
python scripts/run_power.py --variant full
python scripts/run_power.py --variant full_online
python scripts/run_power.py --variant v2_direct_seed2
python scripts/run_power.py --variant v2_direct_mask
python scripts/run_power.py --variant v2_online_nat
python scripts/run_power.py --variant v2_online_nat_mask
python scripts/run_power.py --variant v2_full
python scripts/build_report.py       # 自动生成 report/report.md 与 report/report.docx
```

封面与 §6.3 组员信息维护于 `report/members.json`（4 人，每项含 `name` / `sid` / `contrib`，填写后重跑 `python scripts/build_report.py` 即可）。
