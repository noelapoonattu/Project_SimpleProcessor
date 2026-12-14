module AddSub ( 
   input wire AddSub,
   input logic [8:0] A, B,
   output logic [8:0] out_data
);

always_comb 
   if(AddSub) 
	out_data = A + B;
   else
	out_data = A - B;

endmodule
