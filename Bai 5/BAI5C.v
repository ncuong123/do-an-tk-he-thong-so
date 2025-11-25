module BAI5C (
  output [3:0] Q,
  input clk,
  input rst);
  reg [3:0] value;
  always @(posedge clk) begin
    if (~rst)
      value = 4'b0001;
    else
      begin
        value <= value<<1;
        value [0] <= value [3];
      end
  end
assign Q = value;
endmodule

