module BAI2_C5(
  input wire [1:0] A,
  input wire [1:0] B,
  output wire Y
  );
  assign Y = (A^B) ? 0 : 1;
endmodule
