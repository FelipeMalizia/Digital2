module regd(D, Q, op, clk, rst);
input [3:0] D;
input clk, rst;
input [1:0] op;
output reg [3:0] Q;

always@(posedge clk, negedge rst)begin
	if(!rst) Q <= 0;
	
	else
	case(op)
		2'b00 : Q <= Q;
		2'b01 : Q <= D;
		2'b10 : Q <= {1'b0, Q[3:1]};
		2'b11 : Q <= {Q[2:0], Q[0]};
	endcase
end

endmodule 