`timescale 1ns / 1ps

module tb_BoxCarFilter;

    // Clock and reset signals
    reg clk = 0;
    reg rst = 1;

    // Input and output signals
    reg  [7:0]  pulse_in = 8'd0;
    wire [15:0] pulse_out;

    // Clock period definition (10 ns = 100 MHz)
    localparam CLK_PERIOD = 10;

    // Instantiate the DUT
    BoxCarFilter uut (
        .clk(clk),
        .rst(rst),
        .pulse_in(pulse_in),
        .pulse_out(pulse_out)
    );

    // Clock generation (100 MHz)
    always #(CLK_PERIOD/2) clk = ~clk;

    // Stimulus process
    initial begin
        // Wait for a few cycles before deasserting reset
        #(2.5 * CLK_PERIOD);
        rst = 0;

        // Apply input values
        #(CLK_PERIOD);
        pulse_in = 8'd1;

        #(CLK_PERIOD);
        pulse_in = 8'd1;

        #(CLK_PERIOD);
        pulse_in = 8'd0;

        // Observe output
        #(50_000);  // Wait 50 us

        // End simulation
        $stop;
    end

endmodule
