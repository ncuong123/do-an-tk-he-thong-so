module BAI2C(
  output wire Y,
  input wire A,
  input wire B,
  input wire C,
  input wire D);
  assign Y = ((A^B)^(C^D));
endmodule

