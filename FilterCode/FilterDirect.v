module BoxCarFilter (
    input wire clk,
    input wire rst,
    input wire [7:0] pulse_in,
    output reg [15:0] pulse_out
);

    // Parameters
    localparam LENGTH = 2;

    // Registers
    reg [7:0] Taps [0:LENGTH];
    reg [7:0] Coeff [0:LENGTH];
    wire [15:0] Products [0:LENGTH];
    reg Q6, Q7;
    wire reset;
    
    integer i;

    // Shift Register and Coefficient Initialization
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            for (i = 0; i <= LENGTH; i = i + 1) begin
                Taps[i]  <= 8'h00;
                Coeff[i] <= 8'h01;
            end
        end else begin
            Taps[0] <= pulse_in;
            for (i = 1; i <= LENGTH; i = i + 1) begin
                Taps[i] <= Taps[i-1];
            end
        end
    end

    // Multiply Taps and Coefficients
    generate
        genvar j;
        for (j = 0; j <= LENGTH; j = j + 1) begin : gen_products
            assign Products[j] = Taps[j] * Coeff[j];
        end
    endgenerate

    // Accumulator
    always @(*) begin
        reg [15:0] acc;
        acc = 16'h0000;
        for (i = 0; i <= LENGTH; i = i + 1) begin
            acc = acc + Products[i];
        end
        pulse_out = acc;
    end

    // Reset Synchronizer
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

endmodule
