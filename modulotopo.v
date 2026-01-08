module modulotopo(in, out, ins, clk, rst, fim);

input [3:0] in;
input clk, rst, ins;
output [3:0] out;
output fim;

wire [3:0] qa, qb, qc, saidamux, saidamuxr, saidaUla;	
wire sel_in, selr, enA, enB, enC;
wire [1:0] op_reg, op;

regdefault A(.D(saidamux), .clk(clk), .en(enA), .Q(qa) , .rst(rst));

regdefault B(.D(saidamux), .clk(clk), .en(enB), .Q(qb), .rst(rst));

regdefault C(.D(saidamux), .clk(clk), .en(enC), .Q(qc), .rst(rst));

regd D(.D(saidamuxr), .clk(clk), .Q(out), .op(op_reg), .rst(rst));

mux4b Sel_in(.inA(in), .inB(saidaUla), .out(saidamux), .sel(sel_in));

mux4b Sel_r(.inA(qb), .inB(qc), .out(saidamuxr), .sel(selr));

ula Ula(.out(saidaUla), .inA(qa), .inB(saidamuxr), .op(op));

controlunit machine(.clk(clk), .inst(ins), .enA(enA), .enB(enB), .enC(enC), .sel_in(sel_in), .sel_r(selr), .op(op), .op_reg(op_reg), .rst(rst), .fim(fim));


endmodule
