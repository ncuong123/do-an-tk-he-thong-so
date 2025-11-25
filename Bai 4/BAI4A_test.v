module BAI4A_test(
  output [0:0] LEDR,
  output [1:0] LEDG,
  input [0:0] SW,
  input [1:0] KEY);
  assign LEDR[0] = SW[0];
  BAI4A DUT(
    .Q(LEDR[0]),
    .Qbar(LEDG[0]),
    .D(SW[0]),
    .clk(KEY[1]),
    .rst(KEY[0]));
endmodule
