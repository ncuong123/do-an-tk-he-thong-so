module BAI6_C4(
  input wire a,
  input wire b,
  input wire rst,
  input wire clk,
  output reg [3:0] state
  );
  parameter [2:0] s = 3'b000, f = 3'b001, r = 3'b010, l = 3'b011;
  reg [2:0] p_state, n_state;
  always @(a or b or p_state) begin
    case (p_state)
      s:
        if(a == 1'b0 && b == 1'b0) n_state=s;
        else if (a == 1'b0 && b == 1'b1) n_state=r;
        else if (a == 1'b1 && b == 1'b0) n_state =l;
        else if (a == 1'b1 && b == 1'b1) n_state=f;
      f:
        if(a == 1'b0 && b == 1'b0) n_state=s;
        else if (a == 1'b0 && b == 1'b1) n_state=r;
        else if (a == 1'b1 && b == 1'b0) n_state =l;
        else if (a == 1'b1 && b == 1'b1) n_state=f;
      r:
        if(a == 1'b0 && b == 1'b0) n_state=s;
        else if (a == 1'b0 && b == 1'b1) n_state=r;
        else if (a == 1'b1 && b == 1'b0) n_state =l;
        else if (a == 1'b1 && b == 1'b1) n_state=f;
      l:
        if(a == 1'b0 && b == 1'b0) n_state=s;
        else if (a == 1'b0 && b == 1'b1) n_state=r;
        else if (a == 1'b1 && b == 1'b0) n_state =l;
        else if (a == 1'b1 && b == 1'b1) n_state=f;
      default:
        n_state=s;
    endcase
  end
  always @ (a or b or p_state) begin
    state = 4'b0000;
    state[0] = (p_state == s);
    state[1] = (p_state == f);
    state[2] = (p_state == l);
    state[3] = (p_state == r);
  end
  always @(posedge clk) begin
    if(~rst) p_state = s;
    else p_state = n_state;  
  end
endmodule
