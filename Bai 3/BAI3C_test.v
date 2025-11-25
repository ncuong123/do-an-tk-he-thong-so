module BAI3C_test(
  output [8:0] LEDR,
  output [2:0] LEDG,
  input [8:0] SW);
  assign LEDR[8:0] = SW[8:0];
  BAI3C DUT(
    .Y(LEDG[2:0]),
    .X(SW[7:0]),
    .En(SW[8]));
endmodule
