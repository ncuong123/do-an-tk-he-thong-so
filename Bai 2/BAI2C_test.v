module BAI2C_test(
  output [0:3] LEDR,
  output [0:0] LEDG,
  output [0:3] SW);
  assign LEDR[0:3]=SW[0:3];
  BAI2C DUT(
    .Y(LEDG[0]),
    .A(SW[0]),
    .B(SW[1]),
    .C(SW[2]),
    .D(SW[3]));
endmodule
