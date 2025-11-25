module BAI4_C4(
  output reg [3:0] Q,
  input wire D,
  input wire clk,
  input wire rst
  );
  always @ (posedge clk) begin
    if(~rst)
      Q<=4'b0;
    else
      Q<={D,Q[3:1]};
  end
endmodule

