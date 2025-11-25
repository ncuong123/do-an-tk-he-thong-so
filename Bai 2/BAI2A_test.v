module BAI2A_test(
  output wire [1:0] LEDR,
  output wire [0:0] LEDG,
  input wire [1:0] SW
);
  assign LEDR[1:0] = SW[1:0];
  BAI2A DUT(
    .Y(LEDR[0]),
    .A(SW[0]),
    .B([SW[1])
  );
endmodule

