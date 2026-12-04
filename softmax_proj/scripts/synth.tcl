# ==============================================================================
# synth.tcl -- Vivado 2019.2 non-project flow: synthesis + implementation (OOC)
#
#   vivado -mode batch -source scripts/synth.tcl -tclargs <outdir> <period_ns> <part> \
#          <max_dsp|-1> <io_delay_ns> [GENERIC=VALUE ...]
#
# Out-of-context: the module is implemented as an IP core (no I/O buffers).
# Every non-clock port gets an external delay budget of <io_delay_ns> so that
# boundary paths are constrained as well.
#
# Do NOT use remove_from_collection. In this Vivado 2019.2 it is rejected inside
# an XDC (Designutils 20-1307, the whole set_input_delay is dropped) and is not
# even a command in the batch Tcl interpreter ("invalid command name"). That left
# 29 data inputs unconstrained (logs/failures/F5_input_delay_xdc/). Clock and
# output delay stay in the XDC. Data-input delay is applied with an explicit
# get_ports list, then re-applied after elaboration by walking [all_inputs].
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
puts $fh "set_output_delay -clock clk $io_delay \[all_outputs\]"
# Explicit port list: legal in XDC, and it fails loudly if a name is wrong
# instead of silently dropping the constraint.
puts $fh "set_input_delay -clock clk -max $io_delay \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
puts $fh "set_input_delay -clock clk -min 0 \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
# OOC artifact: the input's launch clock has 0 source latency, the capture clock
# has ~1.7 ns insertion delay. That skew is not present when the core shares a
# clock tree with the external register. Waive input hold only; setup stays checked.
# This is an OOC-stage exemption, NOT a board-level/system hold sign-off (see report 5.1/6.1 F5).
puts $fh "set_false_path -hold -from \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
close $fh
read_xdc -mode out_of_context $xdc

# ---------------------------------------------------------------- synthesis
set cmd [list synth_design -top softmax_top -part $part -mode out_of_context -flatten_hierarchy rebuilt]
foreach g $generics { lappend cmd -generic $g }
if {$max_dsp >= 0} { lappend cmd -max_dsp $max_dsp }
puts "SYNTH_CMD $cmd"
eval $cmd

# Re-apply in the full interpreter by walking ports. This does not call
# remove_from_collection (not a command in this Vivado). Any data input the
# XDC list missed is still constrained before place/route.
set data_in {}
foreach p [all_inputs] {
    if {[get_property NAME $p] ne "clk"} {
        lappend data_in $p
    }
}
if {[llength $data_in] == 0} {
    puts "ERROR: no data input ports found; refusing to report timing"
    exit 1
}
set_input_delay -clock [get_clocks clk] -max $io_delay $data_in
set_input_delay -clock [get_clocks clk] -min 0 $data_in
set_false_path -hold -from $data_in
puts "INPUT_DELAY_APPLIED nports=[llength $data_in] delay_ns=$io_delay hold=false_path"
foreach p $data_in {
    puts "INPUT_DELAY_PORT [get_property NAME $p]"
}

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
# P0-2: split post-route setup paths into the three OOC path groups so that internal
# (reg-to-reg) timing is reported independently of the I/O boundary paths.  The total
# failing-endpoint count alone cannot be attributed to output ports: a 3.5/3.0 ns build
# can fail on internal reg-to-reg paths as well (see report 5.1).
report_timing -setup -from [all_registers] -to [all_registers] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_reg2reg.rpt]
report_timing -setup -from [all_inputs] -to [all_registers] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_in2reg.rpt]
report_timing -setup -from [all_registers] -to [all_outputs] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_out2reg.rpt]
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
# ---- P0-2: per-path-group WNS and failing-endpoint counts (internal vs interface)
set sp_int [get_timing_paths -setup -from [all_registers] -to [all_registers] -max_paths 1 -nworst 1]
set sp_in  [get_timing_paths -setup -from [all_inputs]    -to [all_registers] -max_paths 1 -nworst 1]
set sp_out [get_timing_paths -setup -from [all_registers] -to [all_outputs]   -max_paths 1 -nworst 1]
if {[llength $sp_int] > 0} {
    puts $fh "int_wns_ns=[get_property SLACK $sp_int]"
    puts $fh "int_startpoint=[get_property STARTPOINT_PIN $sp_int]"
    puts $fh "int_endpoint=[get_property ENDPOINT_PIN $sp_int]"
    puts $fh "int_logic_levels=[get_property LOGIC_LEVELS $sp_int]"
    puts $fh "int_datapath_delay=[get_property DATAPATH_DELAY $sp_int]"
} else {
    puts $fh "int_wns_ns=NA"
}
if {[llength $sp_in] > 0} { puts $fh "in_wns_ns=[get_property SLACK $sp_in]" } else { puts $fh "in_wns_ns=NA" }
if {[llength $sp_out] > 0} { puts $fh "out_wns_ns=[get_property SLACK $sp_out]" } else { puts $fh "out_wns_ns=NA" }
puts $fh "fail_int_endpoints=[llength [get_timing_paths -setup -from [all_registers] -to [all_registers] -max_paths 1000 -nworst 1 -slack_lesser_than 0]]"
puts $fh "fail_in_endpoints=[llength [get_timing_paths -setup -from [all_inputs] -to [all_registers] -max_paths 1000 -nworst 1 -slack_lesser_than 0]]"
puts $fh "fail_out_endpoints=[llength [get_timing_paths -setup -from [all_registers] -to [all_outputs] -max_paths 1000 -nworst 1 -slack_lesser_than 0]]"
set ct [file join $outdir check_timing.rpt]
check_timing -verbose -file $ct
set ctf [open $ct r]
set ctt [read $ctf]
close $ctf
set nmiss -1
set route_txt ""
catch { set rf [open [file join $outdir timing_route.rpt] r]; set route_txt [read $rf]; close $rf }
set blob "$ctt\n$route_txt"
if {[regexp {There are (\d+) input ports with no input delay specified} $blob -> nmiss]} {
    # matched
} elseif {[regexp {There are no input ports with no input delay} $blob]} {
    set nmiss 0
}
puts $fh "input_delay_ports=[llength $data_in]"
puts $fh "input_delay_missing=$nmiss"
puts $fh "io_delay_applied=tcl_after_synth"
close $fh
if {$nmiss != 0} {
    puts "ERROR: input delay check failed, missing=$nmiss (see check_timing.rpt)"
    exit 1
}
puts "SYNTH_DONE wns=$wns whs=$whs input_delay_missing=$nmiss"

# functional netlist for gate-level simulation / SAIF based power
write_verilog -force -mode funcsim [file join $outdir softmax_top_funcsim.v]
