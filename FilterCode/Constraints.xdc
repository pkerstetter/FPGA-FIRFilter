## Clock Constraint

# Assign the input clock pin and specify I/O standard
set_property PACKAGE_PIN G15 [get_ports clk]              ;# Connect clk to pin G15
set_property IOSTANDARD LVCMOS18 [get_ports clk]          ;# Use 1.8V logic levels
create_clock -period 10 -name clk_1 [get_ports clk]       ;# Define a 100 MHz clock (10 ns period)


## Output Pin Constraints: pulse_out[15:0]
# Assign each bit of the 16-bit pulse_out signal to a specific FPGA output pin
# and apply the correct I/O standard (LVCMOS18)

# pulse_out[0] to pulse_out[15]
set_property PACKAGE_PIN H19 [get_ports {pulse_out[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[0]}]

set_property PACKAGE_PIN G19 [get_ports {pulse_out[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[1]}]

set_property PACKAGE_PIN L15 [get_ports {pulse_out[2]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[2]}]

set_property PACKAGE_PIN K15 [get_ports {pulse_out[3]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[3]}]

set_property PACKAGE_PIN C13 [get_ports {pulse_out[4]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[4]}]

set_property PACKAGE_PIN C12 [get_ports {pulse_out[5]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[5]}]

set_property PACKAGE_PIN D11 [get_ports {pulse_out[6]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[6]}]

set_property PACKAGE_PIN D10 [get_ports {pulse_out[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[7]}]

set_property PACKAGE_PIN K19 [get_ports {pulse_out[8]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[8]}]

set_property PACKAGE_PIN K18 [get_ports {pulse_out[9]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[9]}]

set_property PACKAGE_PIN E18 [get_ports {pulse_out[10]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[10]}]

set_property PACKAGE_PIN E17 [get_ports {pulse_out[11]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[11]}]

set_property PACKAGE_PIN G18 [get_ports {pulse_out[12]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[12]}]

set_property PACKAGE_PIN F18 [get_ports {pulse_out[13]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[13]}]

set_property PACKAGE_PIN D17 [get_ports {pulse_out[14]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[14]}]

set_property PACKAGE_PIN C17 [get_ports {pulse_out[15]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_out[15]}]


## Input Pin Constraints: pulse_in[7:0]
# Assign each bit of the 8-bit pulse_in signal to an input pin with LVCMOS18 standard

set_property PACKAGE_PIN F12 [get_ports {pulse_in[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[0]}]

set_property PACKAGE_PIN E12 [get_ports {pulse_in[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[1]}]

set_property PACKAGE_PIN H13 [get_ports {pulse_in[2]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[2]}]

set_property PACKAGE_PIN H12 [get_ports {pulse_in[3]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[3]}]

set_property PACKAGE_PIN C7  [get_ports {pulse_in[4]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[4]}]

set_property PACKAGE_PIN C6  [get_ports {pulse_in[5]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[5]}]

set_property PACKAGE_PIN K10 [get_ports {pulse_in[6]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[6]}]

set_property PACKAGE_PIN J10 [get_ports {pulse_in[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {pulse_in[7]}]


## Reset Pin Constraint
# Define location and I/O standard for the rst signal (synchronous reset)

set_property PACKAGE_PIN F7 [get_ports rst]
set_property IOSTANDARD LVCMOS18 [get_ports rst]


## Output Delay Constraints
# Specify setup and hold time requirements for the output relative to clk_1
# These help the tool meet timing when interfacing with external devices

set_output_delay -clock [get_clocks clk_1] -max 0.5 [get_ports {pulse_out[*]}] ;# Setup time
set_output_delay -clock [get_clocks clk_1] -min 0.3 [get_ports {pulse_out[*]}] ;# Hold time


## Input Delay Constraints
# Define expected arrival times of input signals relative to clk_1
# These help the timing engine model external signal propagation delay

set_input_delay -clock [get_clocks clk_1] -max 3   [get_ports {pulse_in[*]}]   ;# Max input delay
set_input_delay -clock [get_clocks clk_1] -min 1.7 [get_ports {pulse_in[*]}]   ;# Min input delay

set_input_delay -clock [get_clocks clk_1] -max 3   [get_ports {rst}]           ;# Max delay for reset
set_input_delay -clock [get_clocks clk_1] -min 1.7 [get_ports {rst}]           ;# Min delay for reset
