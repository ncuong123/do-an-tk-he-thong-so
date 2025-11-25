module BAI3_C2(
  input wire [1:0] A,
  input wire [1:0] B,
  input wire CIN,
  output wire [1:0] SUM,
  output wire COUT
  );
  wire C1;
  BAI3B U0(
    .A(A[0]),
    .B(B[0]),
    .C(CIN),
    .SUM(S[0]),
    .CARRY(C1)
  );
  BAI3B U1(
    .A(A[1]),
    .B(B[1]),
    .C(C1),
    .SUM(S[1]),
    .CARRY(COUT)
  );
endmodule
