module BAI4A(
  output reg Q,
  output wire Qbar,
  input wire D,
  input wire clk,
  input wire rst);
  assign Qbar=~Q;
  always @ (posedge clk)
    begin
      if(~rst)
        Q=1'b0;
      else
        Q=D;
    end
endmodule
