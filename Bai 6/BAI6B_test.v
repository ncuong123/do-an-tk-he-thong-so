module BAI6B_test(
  output [0:0] LEDG,
  input [0:0] SW,
  input [0:1] KEY
);
  BAI6A DUT(
    .x(SW[0]),
    .clk(KEY[1]),
    .rst(KEY[0]),
    .w(LEDG[0])
  );
endmodule


