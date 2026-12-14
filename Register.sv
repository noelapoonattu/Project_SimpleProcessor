module Register ( 
   input wire clk, rst, en,
   input logic [8:0] in_data,
   output logic [8:0] out_data
);

logic [8:0] mem;

always_ff @( posedge clk or posedge rst)
   if(rst)
	out_data <= 'b0;
   else if (en)
	out_data <= in_data;

endmodule
