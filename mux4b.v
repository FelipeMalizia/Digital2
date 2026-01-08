module mux4b(inA, inB, out, sel);
input [3:0] inA, inB;
input sel;
output [3:0] out;

assign out = sel ? inB : inA;

endmodule 