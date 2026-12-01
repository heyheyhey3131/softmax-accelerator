# ==============================================================================
# synth.tcl -- Vivado 2019.2 non-project flow: synthesis + implementation (OOC)
#
#   vivado -mode batch -source scripts/synth.tcl -tclargs <outdir> <period_ns> <part> \
#          <max_dsp|-1> <io_delay_ns> [GENERIC=VALUE ...]
#
# Out-of-context: the module is implemented as an IP core (no I/O buffers).
# All ports get an external delay budget of <io_delay_ns> on both sides so that
# boundary paths are constrained as well.
# Reports: utilization, timing summary, worst paths, power (vectorless).
# ==============================================================================
set outdir   [file normalize [lindex $argv 0]]
set period   [lindex $argv 1]
set part     [lindex $argv 2]
set max_dsp  [lindex $argv 3]
set io_delay [lindex $argv 4]
set generics [lrange $argv 5 end]

set script_dir [file dirname [file normalize [info script]]]
set rtl_dir    [file normalize [file join $script_dir .. rtl]]
file mkdir $outdir
set_param general.maxThreads 4

puts "SYNTH_CFG outdir=$outdir period=$period part=$part max_dsp=$max_dsp io_delay=$io_delay generics=$generics"

foreach f [lsort [glob -directory $rtl_dir *.v]] { read_verilog $f }

# ---------------------------------------------------------------- constraints
set xdc [file join $outdir constraints.xdc]
set fh [open $xdc w]
puts $fh "create_clock -name clk -period $period \[get_ports clk\]"
puts $fh "set_property HD.CLK_SRC BUFGCTRL_X0Y0 \[get_ports clk\]"
puts $fh "set_input_delay  -clock clk $io_delay \[remove_from_collection \[all_inputs\] \[get_ports clk\]\]"
puts $fh "set_output_delay -clock clk $io_delay \[all_outputs\]"
close $fh
read_xdc -mode out_of_context $xdc

# ---------------------------------------------------------------- synthesis
set cmd [list synth_design -top softmax_top -part $part -mode out_of_context -flatten_hierarchy rebuilt]
foreach g $generics { lappend cmd -generic $g }
if {$max_dsp >= 0} { lappend cmd -max_dsp $max_dsp }
puts "SYNTH_CMD $cmd"
eval $cmd

write_checkpoint -force [file join $outdir post_synth.dcp]
report_utilization    -file [file join $outdir util_synth.rpt]
report_timing_summary -file [file join $outdir timing_synth.rpt]

# ---------------------------------------------------------------- implementation
opt_design
place_design
phys_opt_design
route_design

write_checkpoint -force [file join $outdir post_route.dcp]
report_utilization                 -file [file join $outdir util_route.rpt]
report_utilization -hierarchical   -file [file join $outdir util_route_hier.rpt]
report_timing_summary -max_paths 10 -file [file join $outdir timing_route.rpt]
report_timing -setup -max_paths 5 -nworst 1 -file [file join $outdir timing_paths_setup.rpt]
report_timing -hold  -max_paths 3 -nworst 1 -file [file join $outdir timing_paths_hold.rpt]
report_power                       -file [file join $outdir power.rpt]
report_route_status                -file [file join $outdir route_status.rpt]

# ---------------------------------------------------------------- summary (machine readable)
set sp [get_timing_paths -setup -max_paths 1 -nworst 1]
set hp [get_timing_paths -hold  -max_paths 1 -nworst 1]
set wns [get_property SLACK $sp]
set whs [get_property SLACK $hp]
set fh [open [file join $outdir summary.txt] w]
puts $fh "period_ns=$period"
puts $fh "part=$part"
puts $fh "generics=$generics"
puts $fh "max_dsp=$max_dsp"
puts $fh "io_delay_ns=$io_delay"
puts $fh "wns_ns=$wns"
puts $fh "whs_ns=$whs"
puts $fh "wns_startpoint=[get_property STARTPOINT_PIN $sp]"
puts $fh "wns_endpoint=[get_property ENDPOINT_PIN $sp]"
puts $fh "wns_logic_levels=[get_property LOGIC_LEVELS $sp]"
puts $fh "wns_datapath_delay=[get_property DATAPATH_DELAY $sp]"
puts $fh "tns_failing_endpoints=[llength [get_timing_paths -setup -max_paths 1000 -slack_lesser_than 0]]"
close $fh
puts "SYNTH_DONE wns=$wns whs=$whs"

# functional netlist for gate-level simulation / SAIF based power
write_verilog -force -mode funcsim [file join $outdir softmax_top_funcsim.v]
