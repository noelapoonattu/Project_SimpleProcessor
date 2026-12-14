module Dec3x8 (
    input wire [2:0] IR,
    input logic en,
    output logic [7:0] RegSelect);

always_comb begin
   if(en)
	case(IR)
	  3'b000: RegSelect = 8'b1000_0000; 	//R0
	  3'b001: RegSelect = 8'b0100_0000; 	//R1
	  3'b010: RegSelect = 8'b0010_0000;  	//R2
	  3'b011: RegSelect = 8'b0001_0000;  	//R3
	  3'b100: RegSelect = 8'b0000_1000; 	//R4
	  3'b101: RegSelect = 8'b0000_0100;  	//R5
	  3'b110: RegSelect = 8'b0000_0010;  	//R6
	  3'b111: RegSelect = 8'b0000_0001;  	//R7
	  default: RegSelect = 8'b0000_0000;
   endcase

   else 
        RegSelect = 8'b00000000;
end
endmodule
