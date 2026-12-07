open_saif v2_dlut_top1_n128.saif
log_saif [get_objects -r /tb_softmax_top/dut/*]
run all
close_saif
quit
