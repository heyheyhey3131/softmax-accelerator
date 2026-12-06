open_saif pla_n128_uniform.saif
log_saif [get_objects -r /tb_softmax_top/dut/*]
run all
close_saif
quit
