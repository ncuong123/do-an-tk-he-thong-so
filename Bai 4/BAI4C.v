module BAI4C(
  output wire [7:0] Q,
  input wire clk,
  input wire rst,
  input wire [1:0] ctrl,
  input wire [7:0] D
  );
  reg [7:0] S_reg, S_next;
  always @(posedge clk)
    	begin
    	  if(~rst)
    	    S_reg<=0;
  	    else
  	      S_reg<=S_next;
	   end
	always @(ctrl, S_reg)
	 begin
	   case(ctrl)
	     0: S_next=S_reg;
	     1: S_next={D[7],S_reg[7:1]};
	     2: S_next={S_reg[6:0],D[0]};
	     3: S_next=D;
	   endcase
	 end
	 assign Q=S_reg;
endmodule
    

