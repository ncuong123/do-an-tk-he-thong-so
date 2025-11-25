module BAI2B_test(
  output [1:0] LEDR,
  output [0:0] LEDG,
  input [1:0] SW);
  assign LEDR[1:0] = SW[1:0];
  BAI2B DUT(
    .Y(LEDG[0]),
    .A(SW[0]),
    .B(SW[1]));
endmodule
