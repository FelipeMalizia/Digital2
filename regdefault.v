module regdefault(D, clk, Q, en, rst);
input [3:0] D;
input clk, en ,rst;
output reg [3:0] Q;

always@(posedge clk, negedge rst)begin
   if(!rst) Q <= 0;
	else if(en) Q <= D;

end

endmodule 