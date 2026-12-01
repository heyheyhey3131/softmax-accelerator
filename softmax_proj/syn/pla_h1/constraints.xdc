create_clock -name clk -period 5.0 [get_ports clk]
set_property HD.CLK_SRC BUFGCTRL_X0Y0 [get_ports clk]
set_input_delay  -clock clk 1.000 [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -clock clk 1.000 [all_outputs]
