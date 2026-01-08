module ula(inA, inB, op, out);
input [3:0] inA, inB;
input [1:0] op;
output reg [3:0] out;

always@(*)begin
	case(op)
		2'b00 : out <= inA;
		2'b01 : out <= inA + inB;
		2'b10 : out <= inA - inB;
		2'b11 : out <= ~inA;
	endcase
end

endmodule
