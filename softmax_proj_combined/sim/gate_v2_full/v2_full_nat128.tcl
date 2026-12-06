open_saif v2_full_nat128.saif
log_saif [get_objects -r /tb_softmax_top/dut/*]
run all
close_saif
quit
