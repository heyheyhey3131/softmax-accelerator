# timing_probe.tcl -- list the worst setup paths of an implemented checkpoint, grouped by endpoint register
# vivado -mode batch -source scripts/timing_probe.tcl -tclargs <dcp> [max_paths]
set dcp [lindex $argv 0]
set np  [expr {[llength $argv] > 1 ? [lindex $argv 1] : 200}]
open_checkpoint $dcp
set seen [dict create]
foreach p [get_timing_paths -setup -max_paths $np -nworst 1] {
    set sp [get_property STARTPOINT_PIN $p]
    set ep [get_property ENDPOINT_PIN $p]
    regsub {\[\d+\]} $sp {[*]} spg
    regsub {\[\d+\]} $ep {[*]} epg
    set key "$spg -> $epg"
    if {![dict exists $seen $key]} {
        dict set seen $key 1
        puts [format "PATH slack=%7.3f delay=%6.3f lvl=%2d  %s" [get_property SLACK $p] [get_property DATAPATH_DELAY $p] [get_property LOGIC_LEVELS $p] $key]
    }
}
