set_clock_latency -source -early -max -rise  -0.645707 [get_ports {clk}] -clock clk 
set_clock_latency -source -early -max -fall  -0.684619 [get_ports {clk}] -clock clk 
set_clock_latency -source -late -max -rise  -0.645707 [get_ports {clk}] -clock clk 
set_clock_latency -source -late -max -fall  -0.684619 [get_ports {clk}] -clock clk 
