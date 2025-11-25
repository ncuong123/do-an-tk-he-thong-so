module BAI5_C1(
  output [3:0] Q,
  input clk,
  input rst
  );
  reg [3:0] value;
  always @(posedge clk)
    begin
      if(~rst)
        value<=4'b1111;
      else
        value<=value - 4'd1;
    end
    assign Q=value;
endmodule


