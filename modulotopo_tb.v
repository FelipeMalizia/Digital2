`timescale 1ns/100ps
module modulotopo_tb();
  reg ins, clk, rst;
  reg [3:0] data;
  wire [3:0] out;
  wire fim;
  
 modulotopo DUT(.in(data), .out(out), .ins(ins), .clk(clk), .rst(rst), .fim(fim));

 always begin
	#1 clk = !clk;
end

initial begin
	clk = 0;
	ins = 1;
   rst = 1;
	#1 rst = 0;
	#1 rst = 1;
	#1 data = 4'b0011;
	#2 data = 4'b0010;
	#2 data = 4'b0101;

end


initial begin 
	#40 $stop;
end



endmodule 