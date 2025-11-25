module BAI4B(
  output reg [3:0] Q,
  input wire D,
  input wire clk,
  input wire rst
  );
  always @ (posedge clk) begin
    if(~rst)
      Q<=4'b0;
    else
      Q<={Q[2:0],D};
  end
endmodule

