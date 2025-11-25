module BAI3A(
  output wire SUM,
  output wire CARRY,
  input wire A,
  input wire B);
  assign SUM = A^B;
  assign CARRY = A&B;
endmodule
