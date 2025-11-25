module BAI4_C1(
  output reg Q,
  output wire Qbar,
  input wire D,
  input wire clk,
  input wire rst,
  input wire preset
  );
  assign Qbar=~Q;
  always @ (posedge clk)
    begin
      if(preset)
        Q=1'b1;
      else if(~rst)
        Q=1'b0;
      else
        Q=D;
    end
endmodule

