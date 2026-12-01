create_clock -name clk -period 3.5 [get_ports clk]
set_property HD.CLK_SRC BUFGCTRL_X0Y0 [get_ports clk]
set_input_delay  -clock clk 0.700 [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -clock clk 0.700 [all_outputs]
