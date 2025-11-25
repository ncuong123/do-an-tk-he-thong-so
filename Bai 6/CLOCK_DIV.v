module CLOCK_DIV (
    input wire clk,      // clock 50 MHz
    input wire rst,      // reset mức thấp
    output wire clk3     // xung 3 Hz
);

    reg [24:0] q;        // Bộ đếm 25 bit

    always @(posedge clk) begin
        if (~rst)
            q <= 25'd0;
        else
            q <= q + 1'b1;
    end

    assign clk3 = q[24]; // tạo xung tần thấp

endmodule

