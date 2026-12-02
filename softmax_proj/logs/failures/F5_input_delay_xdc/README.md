# F5 输入 delay 约束未生效

Vivado 2019.2 不接受 XDC 里的 `remove_from_collection`（CRITICAL WARNING Designutils 20-1307），整句 `set_input_delay` 被丢弃。修复前 `syn/full` 有 29 个输入端口没有 input delay，WNS=+0.809 ns 只覆盖内部与输出路径。

本目录保留修复前证据：

- `constraints_broken.xdc`：失效的约束
- `vivado_warning.txt`：20-1307
- `check_timing_excerpt.txt`：`no input delay` = 29
- `summary_pre_fix.txt` / `summary_online_pre_fix.txt`：修复前 full / full_online 的 WNS

修复在 `scripts/synth.tcl`：XDC 用显式 `get_ports` 列表写 input delay；综合后再遍历 `[all_inputs]` 补施加。本机 Vivado 的 batch Tcl 里 `remove_from_collection` 直接是 invalid command name，任何位置都不能用。`check_timing` 的缺失数必须为 0，否则脚本失败。修复后的数字以重跑后的 `syn/full/summary.txt` 为准，不要再引用 +0.809 ns 作为完整接口时序。
