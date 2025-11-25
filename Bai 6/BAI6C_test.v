module BAI6C_test (
    input wire CLOCK_50, 
    input wire [0:0] KEY,
    output wire [5:0] LEDR,
    output wire [0:0] LEDG
);

    wire clk3;

    assign LEDG[0] = KEY[0];   // hiển thị nút nhấn lên LEDG

    // Gọi module chia clock
    CLOCK_DIV U1 (
        .clk (CLOCK_50),
        .rst (KEY[0]),
        .clk3 (clk3)
    );

    // Gọi module BAI6C (module sinh hiệu ứng đèn)
    BAI6C U2 (
        .clk   (clk3),
        .rst   (KEY[0]),
        .lights(LEDR[5:0])
    );

endmodule

