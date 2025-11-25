module BAI4_C2(
  output reg [3:0] Q,
  input wire D,
  input wire clk,
  input wire rst
  );
  always @ (posedge clk)
    if(~rst)
      Q<=4'b0;
    else
      Q<=(Q << 1) | D;
endmodule

