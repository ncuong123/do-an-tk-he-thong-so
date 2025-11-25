module BAI3_C1(
  input wire A,
  input wire B,
  input wire C,
  output wire SUM,
  output wire CARRY
  );
  assign SUM = A^B^C;
  assign CARRY = C&(A^B)|A&B;
endmodule
