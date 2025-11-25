module BAI5C_test(
  output [3:0] LEDR,
  output [2:0] LEDG,
  input [1:0] KEY
);
  assign LEDG[1:0] = KEY[1:0];
  BAI5C DUT(
    .Q(LEDR[3:0]),
    .clk(KEY[1]),
    .rst(KEY[0])
  );
endmodule


