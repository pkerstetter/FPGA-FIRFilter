module BoxCarFilter (
    input wire clk,                        // Clock input
    input wire rst,                        // Synchronous reset
    input wire [7:0] pulse_in,             // 8-bit input
    output reg [15:0] pulse_out            // 16-bit output
);

    parameter LENGTH = 20;                 // Filter length

    // Internal registers
    reg [15:0] Taps [0:LENGTH];            // Tap registers
    reg [7:0] Coeff [0:LENGTH];            // Coefficients
    reg Q6, Q7;                            // Reset delay stages
    wire reset;                            // Delayed reset signal

    integer i;

    // Reset delay logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            Q6 <= 1'b0;
            Q7 <= 1'b0;
        end else begin
            Q6 <= 1'b1;
            Q7 <= Q6;
        end
    end

    assign reset = Q7;

    // Main FIR filter process
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            // Initialize taps and coefficients
            for (i = 0; i <= LENGTH; i = i + 1) begin
                Taps[i] <= 16'd0;
                Coeff[i] <= 8'd1; // Boxcar filter uses constant coefficients
            end
        end else begin
            // Compute new filter output
            Taps[LENGTH] <= pulse_in * Coeff[LENGTH];

            for (i = 1; i <= LENGTH; i = i + 1) begin
                Taps[LENGTH - i] <= (pulse_in * Coeff[LENGTH - i]) + Taps[LENGTH - i + 1];
            end

            pulse_out <= Taps[0]; // Output the accumulated result
        end
    end

endmodule
