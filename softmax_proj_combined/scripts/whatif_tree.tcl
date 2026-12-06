# whatif_tree.tcl -- synthesis-only resource estimate of the literal reduction tree
#   vivado -mode batch -source scripts/whatif_tree.tcl -tclargs <outdir> <N> <W> <OP> [PART]
set outdir [file normalize [lindex $argv 0]]
set part   [expr {[llength $argv] >= 5 ? [lindex $argv 4] : "xc7z020clg400-1"}]
set script_dir [file dirname [file normalize [info script]]]
file mkdir $outdir
read_verilog [file normalize [file join $script_dir .. whatif reduce_tree.v]]
set fh [open [file join $outdir c.xdc] w]
puts $fh "create_clock -name clk -period 5.0 \[get_ports clk\]"
close $fh
read_xdc -mode out_of_context [file join $outdir c.xdc]
synth_design -top reduce_tree -part $part -mode out_of_context \
    -generic N=[lindex $argv 1] -generic W=[lindex $argv 2] -generic OP=[lindex $argv 3]
report_utilization -file [file join $outdir util_synth.rpt]
report_timing_summary -file [file join $outdir timing_synth.rpt]
