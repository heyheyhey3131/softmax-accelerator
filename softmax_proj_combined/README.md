# 题 13 Softmax 加速器（`softmax_proj_combined` — 基线验收 + v2 协同升级合并版）

面向 Transformer 注意力的定点 Softmax 单算子加速器（《先进数字集成电路设计》课程设计第 13 题，base×1.4）：INT8 输入（缩放 `S=1/8`）、向量长度 `N=1..256` 运行时可配、safe softmax、Q0.8 输出、AXI4-Stream 接口。

本工程把两个源工程中经核查的部分合并，并在同一台机器上用同一批 `run_all.py` 重跑验证。实际使用的工具版本、器件与全部数字以 `report/report.md`、`results/manifest.json` 和各工具日志头为准（脚本不从安装路径猜版本）。

- **来自原工程（`softmax_proj`）**：
  1. 未改动的 `model/golden_model.py`（与 `题13_资料包/golden_model.py` SHA-256 相同）；默认构建的 PLA / `i-exp` / LOD 4 步 NR 与它逐位一致，base-2 online 与自建的 `golden_ext.py` 逐位一致；
  2. 未缩水的回归规模（`--trials-default 2000`、`--trials-other 1000`、`--trials-mixed 1500`、`--trials-variant 200`、`--trials-online 1000`、`--trials-v2 400`）与 SHA-256 哈希清单；
  3. P0-2 时序口径：OOC 全接口 WNS 与片内 `reg-to-reg` WNS 分列；**保证频率只对收敛（MET）变体给出且等于约束频率，违例变体不给任何 Fmax**；OOC 输入 Hold 为豁免，不是板级签核；
  4. 11 步 `run_all.py`、脚本 fail-fast 门禁与失败档案（F0–F6；其中 F6 是分支在 Vivado 2025.2 / `xc7a100t` 上的历史存档，不属于本批次）。
- **原样继承自升级分支（`softmax_proj_branch`）的 v2 硬件**（合并提交时 18 个 `rtl/*.v` 与 6 个 `model/*.py` 与分支对应文件文本相同，不是合并阶段重新设计的）：
  1. 95 项直查 Exp LUT（`rtl/softmax_exp_lut.v`）：0 DSP、2 拍，在全部 256 个差值点上与 `golden_model.exp_pla_int(h=0.125)` 相同；
  2. 64×16-bit 无减法种子表 + 1~2 步 NR 倒数（`USE_SEED_LUT=1`）：对倒数子域的全部 33,488,896 个分母穷举 0 下溢/0 溢出；
  3. 自然底单遍 Online Softmax（`rtl/softmax_online_nat.v`，`EN_ONLINE=2`）：`e^(q/8) = 2^k · M`，单口 `256×26-bit` ROM 在 LOAD/OUT 复用；
  4. 全模式 Attention Mask（`EN_MASK=1`）。
- **本轮修订新增**：
  1. 严格 top-1 保持可选构建 `EN_TOP1=1`（`rtl/softmax_top1.v`、`model/golden_top1.py`、`tb/tb_top1.v`）。默认构建（`EN_TOP1=0`）与原 golden 逐位一致，但在近并列行上**不满足**严格 top-1（原 golden 自身如此）；`EN_TOP1=1` 构建保证输出的首索引 argmax 等于首个最大输入，代价是并列行输出与原 golden 不同、每帧 +2 拍。两种要求分构建满足，见报告 4.6；
  2. 每个 SAIF 负载的帧周期取自它自己的门级仿真日志，能效逐负载复算（`results/saif_energy.csv`）；
  3. 与自然底 online 同算法的 CPU 软件基线；固化 `pla_h0p125` 的同负载 SAIF；
  4. 同批证据清单（`syn/*/build_manifest.json`、`results/manifest.json`）与最终日志中的文档哈希。

- **终审收敛升级（关闭原“剩余诚实边界”全部可工程收敛项）**：
  1. `scripts/verify_bounds.py`：完成全 33,488,896 分母穷举 + 凸包极值定理与 Q.20 上界解析证明，将 `PLA h=0.125 + 4NR`、`v2 Direct 95-LUT + 2NR`、`v2 自然底 Online + 2NR/1NR` 以及 `EN_TOP1=1` 的 `MAX ≤ 1.000 LSB` 与 top-1 从“已测样本”升级为**覆盖全部 `256^256` 合法 INT8 输入空间的数学定理**；同步给出 Direct `1NR` 合法反例（`1.0049 LSB`）、`t1_n152_forced_floor` 唯一解定理、不依赖 `golden_top1.py` 的独立 FP64 公理 RTL 核验，以及 `N=8 uniform` P99 等于理想 `FP64→Q0.8` 饱和下界（硬件额外 P99 = `0.0000 LSB`）的定量证明；
  2. `model/cpu_kernels.c` + `scripts/baseline_cpu.py`：新增 `gcc -O3 -march=native` 编译的原生 C 单线程基线（全部 2^20 元素 bit-exact），消除 Python/numpy 解释器开销边界；
  3. `rtl/softmax_recip.v` 种子 ROM 重定时（0 额外拍显著提升 200 MHz WNS）+ `rtl/softmax_top.v` 专用低扇出 `s_axis_tready` 输出寄存器 + `scripts/run_synth.py` 进程级 `_vivado_tmp` / `XILINX_LOCAL_USER_DATA=no` 隔离彻底根治 F2（全量 24 变体 0 次重试）；
  4. `scripts/cross_device_check.py`：同批 Vivado 下完成第二颗器件 Kintex-7 `xc7k70tfbv676-1` 跨器件复跑，并与历史 Vivado 2019.2 / Zynq-7020 `xc7z020clg400-1` 形成三方跨版本/跨器件实测对照。

仅剩客观条件与人工项：无物理 FPGA 板卡故功耗为 Vivado 门级 SAIF 估算、CPU 功耗按标称 PBP 假设；可选加分项（RMSNorm / 多路并行 PE / GPU / ASIC 后端）未做；组员姓名、学号与逐人贡献需由组员本人填写 `report/members.json` 后提交。

---

## 环境依赖

- **操作系统**：Windows（PowerShell / CMD）
- **Python 3.12+**：`numpy`、`matplotlib`、`python-docx`
- **MinGW `gcc`**（用于 `-O3 -march=native` 编译 `model/cpu_kernels.c`，自动搜索 PATH 与 Vivado 内置 `tps/mingw`）
- **Vivado**（含 `xsim` 与综合/实现工具链）：自动检测 `D:\Applications\Xilinx\Vivado\2019.2\bin` 与 `E:\AMDDesignTools\2025.2\Vivado\bin`，可用环境变量 `VIVADO_BIN` 覆盖。版本号与 build 号由脚本从 `vivado -version` 与各工具日志头读取并写入结果文件
- **目标器件**：Vivado 2025.2 默认 `xc7a100tcsg324-1`（可用 `FPGA_PART` 覆盖），跨器件复跑默认 `xc7k70tfbv676-1`（可用 `XDEV_PART` 覆盖）

---

## 一键复现命令

在 `softmax_proj_combined/` 目录下运行（随机种子基值固定为 `20261201`）：

```powershell
# 一键全流程，12 步：回归 → 主器件全变体综合实现 → 跨器件 Kintex-7 复跑 → 门级 SAIF 功耗
#                    → whatif → CPU 基线（含原生 C -O3）→ 扫参 → online 评估
#                    → 边界/O=PV/严格 top-1/全域解析上界证明 → 表格 → 图 → 报告 + 证据清单
.\run_all.bat
# 或等价命令：
python scripts/run_all.py

# 分步执行
.\run_regression.bat                 # 全量仿真回归（4 项单元测试 + 19 个顶层组，其中 4 个为 EN_TOP1=1）
.\run_synth.bat --all                # 全部变体 Vivado OOC 综合+实现（每个变体写 syn/<变体>/build_manifest.json）
.\run_sweep.bat                      # 设计空间扫描 + RTL 关键点复核 + Pareto 图
python scripts/run_power.py --variant full              # 也可为 full_online / pla_h0p125 / v2_direct_seed2 /
python scripts/run_power.py --variant v2_online_nat     #   v2_direct_mask / v2_online_nat_mask / v2_full /
python scripts/run_power.py --variant v2_direct_top1    #   v2_online_nat_top1
python scripts/top1_eval.py          # 严格 top-1 方案的定点模型级评估
python scripts/make_tables.py        # 能效表（逐负载复算 SAIF 派生指标）
python scripts/build_report.py       # 生成 report/report.md 与 report/report.docx（缺结果或不同批即报错）
python scripts/make_manifest.py      # 生成并核对 results/manifest.json
```

### DCP 不随仓库分发

根目录 `.gitignore` 忽略 `*.dcp`，所以普通 `git clone` 得到的工程里没有 `syn/*/post_route.dcp`（文本报告与功能网表在仓库里，checkpoint 不在）。只想重算功耗时必须先综合：

```powershell
python scripts/run_synth.py --only v2_online_nat     # 或 --all
python scripts/run_power.py --variant v2_online_nat
```

`run_power.py` 发现缺 DCP 或网表时直接报错并打印上述步骤，不会沿用旧的 SAIF/功耗结果；`make_tables.py` 与 `build_report.py` 还会核对功耗结果里记录的 DCP/网表哈希是否等于当前 `syn/<变体>/` 的产物，不一致即拒绝生成表格和报告。

### 证据封存

完整的 `run_all.py`（不带 `--only/--skip`）结束后，`logs/run_all_final.log` 顶部列出 `report/report.md`、`report/report.docx`、`results/report_values.json`、`results/manifest.json` 的 SHA-256。之后如果单独重建报告，文件哈希会与该日志不符；部分运行只写 `logs/run_all_last.log`，不覆盖全流程日志。

封面与 §6.3 组员信息维护于 `report/members.json`（4 人，每项含 `name` / `sid` / `contrib`）。填写后需要重新生成报告；若要保持“最终文档被全流程日志封存”，请重跑完整的 `run_all.py`。
