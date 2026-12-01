# power_saif.tcl -- SAIF annotated power of an implemented checkpoint
#   vivado -mode batch -source scripts/power_saif.tcl -tclargs <post_route.dcp> <file.saif> <out.rpt>
set dcp  [lindex $argv 0]
set saif [lindex $argv 1]
set rpt  [lindex $argv 2]
open_checkpoint $dcp
read_saif -file $saif -strip_path tb_softmax_top/dut
report_power -file $rpt
