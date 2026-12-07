# ==============================================================================
# synth.tcl -- Vivado non-project flow: synthesis + implementation (OOC)
#
#   vivado -mode batch -source scripts/synth.tcl -tclargs <outdir> <period_ns> <part> \
#          <max_dsp|-1> <io_delay_ns> [GENERIC=VALUE ...]
#
# Out-of-context: the module is implemented as an IP core (no I/O buffers).
# Every non-clock port gets an external delay budget of <io_delay_ns>.
# Post-route timing explicitly separates:
#   - overall worst setup/hold (timing_paths_setup.rpt / timing_paths_hold.rpt)
#   - internal reg-to-reg setup (timing_paths_reg2reg.rpt)
#   - input-to-reg setup       (timing_paths_in2reg.rpt)
#   - reg-to-output setup      (timing_paths_reg2out.rpt)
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
puts $fh "set_input_delay -clock clk -max $io_delay \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
puts $fh "set_input_delay -clock clk -min 0 \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
# OOC waiver: input launch clock has 0 source latency while internal capture clock has
# BUFG insertion delay (~1.7 ns). Waive input hold in OOC only; system-level hold must be
# signed off after integration on a shared clock tree.
puts $fh "set_false_path -hold -from \[get_ports {rst_n start s_axis_tvalid s_axis_tlast s_axis_tuser m_axis_tready cfg_N\[*\] cfg_mode\[*\] cfg_h\[*\] cfg_iters\[*\] s_axis_tdata\[*\]}\]"
close $fh
read_xdc -mode out_of_context $xdc

# ---------------------------------------------------------------- synthesis
set cmd [list synth_design -top softmax_top -part $part -mode out_of_context -flatten_hierarchy rebuilt]
foreach g $generics { lappend cmd -generic $g }
if {$max_dsp >= 0} { lappend cmd -max_dsp $max_dsp }
puts "SYNTH_CMD $cmd"
eval $cmd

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

write_checkpoint -force [file join $outdir post_synth.dcp]
report_utilization    -file [file join $outdir util_synth.rpt]
report_timing_summary -file [file join $outdir timing_synth.rpt]

# ---------------------------------------------------------------- implementation
opt_design
place_design
phys_opt_design
route_design
set wns_pre [get_property SLACK [get_timing_paths -setup -max_paths 1 -nworst 1]]
if {$wns_pre < 0.0 && $wns_pre > -0.6} {
    puts "POST_ROUTE_PHYS_OPT triggered (wns_pre=$wns_pre ns)"
    phys_opt_design -directive AggressiveExplore
    route_design -directive Explore
}

write_checkpoint -force [file join $outdir post_route.dcp]
report_utilization                 -file [file join $outdir util_route.rpt]
report_utilization -hierarchical   -file [file join $outdir util_route_hier.rpt]
report_timing_summary -max_paths 10 -file [file join $outdir timing_route.rpt]
report_timing -setup -max_paths 5 -nworst 1 -file [file join $outdir timing_paths_setup.rpt]
report_timing -hold  -max_paths 3 -nworst 1 -file [file join $outdir timing_paths_hold.rpt]
report_timing -setup -from [all_registers] -to [all_registers] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_reg2reg.rpt]
report_timing -setup -from $data_in -to [all_registers] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_in2reg.rpt]
report_timing -setup -from [all_registers] -to [all_outputs] -max_paths 5 -nworst 1 \
    -file [file join $outdir timing_paths_reg2out.rpt]
report_power                       -file [file join $outdir power.rpt]
report_route_status                -file [file join $outdir route_status.rpt]

# ---------------------------------------------------------------- summary (machine readable)
set sp [get_timing_paths -setup -max_paths 1 -nworst 1]
set hp [get_timing_paths -hold  -max_paths 1 -nworst 1]
set sp_int [get_timing_paths -setup -from [all_registers] -to [all_registers] -max_paths 1 -nworst 1]
set sp_in  [get_timing_paths -setup -from $data_in -to [all_registers] -max_paths 1 -nworst 1]
set sp_out [get_timing_paths -setup -from [all_registers] -to [all_outputs] -max_paths 1 -nworst 1]

set wns [get_property SLACK $sp]
set whs [get_property SLACK $hp]
set fail_all [llength [get_timing_paths -setup -max_paths 2000 -nworst 1 -slack_lesser_than 0]]
set fail_out [llength [get_timing_paths -setup -to [all_outputs] -max_paths 2000 -nworst 1 -slack_lesser_than 0]]
set fail_int [llength [get_timing_paths -setup -from [all_registers] -to [all_registers] -max_paths 2000 -nworst 1 -slack_lesser_than 0]]
set fail_in  [llength [get_timing_paths -setup -from $data_in -to [all_registers] -max_paths 2000 -nworst 1 -slack_lesser_than 0]]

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
puts $fh "tns_failing_endpoints=$fail_all"
puts $fh "out_failing_endpoints=$fail_out"
puts $fh "int_failing_endpoints=$fail_int"
puts $fh "in2reg_failing_endpoints=$fail_in"
if {[llength $sp_int] > 0} {
    puts $fh "int_wns_ns=[get_property SLACK $sp_int]"
    puts $fh "int_startpoint=[get_property STARTPOINT_PIN $sp_int]"
    puts $fh "int_endpoint=[get_property ENDPOINT_PIN $sp_int]"
    puts $fh "int_logic_levels=[get_property LOGIC_LEVELS $sp_int]"
    puts $fh "int_datapath_delay=[get_property DATAPATH_DELAY $sp_int]"
}
if {[llength $sp_in] > 0} {
    puts $fh "in2reg_wns_ns=[get_property SLACK $sp_in]"
}
if {[llength $sp_out] > 0} {
    puts $fh "reg2out_wns_ns=[get_property SLACK $sp_out]"
}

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
puts "SYNTH_DONE wns=$wns whs=$whs int_wns=[expr {[llength $sp_int]>0 ? [get_property SLACK $sp_int] : {n/a}}] input_delay_missing=$nmiss"

write_verilog -force -mode funcsim [file join $outdir softmax_top_funcsim.v]
