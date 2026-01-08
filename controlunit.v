module controlunit(clk, inst, enA, enB, enC, sel_in, sel_r, op, op_reg, rst, fim);
input clk, inst, rst;
output reg enA, enB, enC, sel_in, sel_r, fim;
output reg [1:0] op, op_reg;
localparam S0 = 4'b0000 , S1 = 4'b0001, S2 = 4'b0010, S3 = 4'b0011, S4 = 4'b0100, S5 = 4'b0101, S6 = 4'b0110, S7 = 4'b0111, S8 = 4'b1000, S9 = 4'b1001, S10 = 4'b1010;
reg [3:0] state; 

always@(posedge clk, negedge rst)begin

	if(!rst) state <= S0;
	else
		case(state)
			S0: state <= S1;
			S1: state <= S2;
			S2: state <= S3;
			S3: if(inst) state <= S8; else state <= S4;
			S4: state <= S5;
			S5: state <= S6;
			S6: state <= S7;
			S7: state <= S0;
			S8: state <= S9;
			S9: state <= S10;
			S10: state <= S0;
		endcase
end


always@(*)begin
	case(state)
		S0:begin enA <= 1'b1; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b0; op_reg <= 1'b0; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0;end
		S1:begin enA <= 1'b0; enB <= 1'b1; enC <= 1'b0; sel_in <= 1'b0; op_reg <= 1'b0; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0;end
		S2:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b1; sel_in <= 1'b0; op_reg <= 1'b0; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0;end
		S3:begin enA <= 1'b1; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b00; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0; end
		S4:begin enA <= 1'b1; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b00; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0; end
		S5:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b1; sel_in <= 1'b1; op_reg <= 2'b00; sel_r <= 1'b1; op <= 2'b10; fim <= 1'b0; end
		S6:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b01; sel_r <= 1'b1; op <= 2'b10; fim <= 1'b0; end
		S7:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b01; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b1; end
		S8:begin enA <= 1'b0; enB <= 1'b1; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b01; sel_r <= 1'b1; op <= 2'b01; fim <= 1'b0; end
		S9:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b10; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b0; end
		S10:begin enA <= 1'b0; enB <= 1'b0; enC <= 1'b0; sel_in <= 1'b1; op_reg <= 2'b00; sel_r <= 1'b0; op <= 2'b01; fim <= 1'b1; end
	endcase
end

endmodule 