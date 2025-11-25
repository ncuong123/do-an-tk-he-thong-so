module BAI5B_test(
  output [3:0] LEDR,
  output [2:0] LEDG,
  input [1:0] KEY,
  input [0:0] SW
);
  assign LEDG[1:0] = KEY[1:0];
  assign LEDG[2] = SW[0];
  BAI5B DUT(
    .Q(LEDR[3:0]),
    .clk(KEY[1]),
    .rst(KEY[0]),
    .up_down(SW[0])
  );
endmodule

