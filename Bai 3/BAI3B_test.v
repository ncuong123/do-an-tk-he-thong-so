module BAI3B_test(
  output [2:0] LEDR,
  output [2:0] LEDG,
  input [2:0] SW);
  assign LEDR[2:0]=SW[2:0];
  BAI3B DUT(
  .SUM(LEDG[0]),
  .CARRY(LEDG[1]),
  .A(SW[2]),
  .B(SW[1]),
  .C(SW[0]));
endmodule

