module BAI4_C5(
  output reg [3:0] Q,
  input wire D,
  input wire clk,
  input wire rst
  );
  wire qbar0, qbar1, qbar2, qbar3;
  BAI4A FF0(
    .Q(Q[0]),
    .Qbar(qbar0),
    .D(D),
    .clk(clk),
    .rst(rst)
  );
  BAI4A FF1(
    .Q(Q[1]),
    .Qbar(qbar1),
    .D(Q[0]),
    .clk(clk),
    .rst(rst)
  );
  BAI4A FF2(
    .Q(Q[2]),
    .Qbar(qbar2),
    .D(Q[1]),
    .clk(clk),
    .rst(rst)
  );
  BAI4A FF3(
    .Q(Q[3]),
    .Qbar(qbar3),
    .D(Q[2]),
    .clk(clk),
    .rst(rst)
  );
endmodule

