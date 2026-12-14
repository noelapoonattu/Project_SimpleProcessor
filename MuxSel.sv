module MuxSel (
    input wire [9:0] sel,
    input logic [2**(9) -1 : 0] in_data,
    output logic [8:0] out_data);

always_comb begin
   case(sel)
	10'b10_0000_0000: out_data = in_data[8:0];  	//R0
	10'b01_0000_0000: out_data = in_data[17:9];  	//R1
	10'b00_1000_0000: out_data = in_data[26:18];  	//R2
	10'b00_0100_0000: out_data = in_data[35:27];  	//R3
	10'b00_0010_0000: out_data = in_data[44:36];  	//R4
	10'b00_0001_0000: out_data = in_data[53:45];  	//R5
	10'b00_0000_1000: out_data = in_data[62:54];  	//R6
	10'b00_0000_0100: out_data = in_data[71:63];  	//R7
	10'b00_0000_0010: out_data = in_data[80:72];  	//G
	10'b00_0000_0001: out_data = in_data[89:81];  	//Din
	default		: out_data = 'bx;
   endcase

end

endmodule

