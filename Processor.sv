

module Processor (
   input wire clk, rst, Run,
   input logic [8:0] Din,
   output logic [8:0] Bus,
   output logic Done
);

logic [1:0] CTime, NTime;
parameter logic [1:0] T0 = 2'b00, T1 = 2'b01, T2 = 2'b10, T3 = 2'b11;


logic [8:0] R0 = 0, R1 = 0, R2 = 0, R3 = 0, R4 = 0, R5 = 0, R6 = 0, R7 = 0, G = 0, Gin = 0, A =0, out_data = 0, IRData = 0;

logic [20:0] ctrlsel; // [20:13] = R0Sel:R7Sel; [12] = GinSel; [11] = DinSel; [10:3] = R0en:R7en; [2] = Ain; [1] = AddSub; [0] = Gin;
logic IRen = 0,Rx = 0,Ry = 0;
logic [7:0] xRegSel = 'b0, yRegSel = 'b0;
wire [2:0] IRctrl ;
wire [2:0] xReg ;
wire [2:0] yReg ;

assign IRctrl = IRData[8:6];
assign xReg = IRData[5:3];
assign yReg = IRData[2:0];

logic [2**(9) -1 : 0] in_data ;
assign in_data= { Din, G, R7, R6, R5, R4, R3, R2, R1, R0 };

always_ff @(posedge clk or posedge rst)
   if (rst)
	CTime <= T0;
   else
	CTime <= NTime;



always_comb begin
    case (CTime)
        T0: NTime = (Run && ~Done && ~rst) ? T1 : T0;
        T1: NTime = (Run && ~Done && ~rst) ? T2 : T0;
        T2: NTime = (Run && ~Done && ~rst) ? T3 : T0;
        T3: NTime = T0;
        default: NTime = T0;
    endcase
end





Register IReg( clk, rst, IRen, Din, IRData);
Dec3x8 Decx(xReg, Rx, xRegSel);
Dec3x8 Decy(yReg, Ry, yRegSel);
MuxSel MuxS(ctrlsel[20:11] , in_data, out_data);


Register Reg0( clk, rst, ctrlsel[10], out_data, R0); //20
Register Reg1( clk, rst, ctrlsel[9], out_data, R1); //19
Register Reg2( clk, rst, ctrlsel[8], out_data, R2); //18
Register Reg3( clk, rst, ctrlsel[7], out_data, R3); //17
Register Reg4( clk, rst, ctrlsel[6], out_data, R4); //16
Register Reg5( clk, rst, ctrlsel[5], out_data, R5); //15
Register Reg6( clk, rst, ctrlsel[4], out_data, R6); //14
Register Reg7( clk, rst, ctrlsel[3], out_data, R7); //13
Register RegA( clk, rst, ctrlsel[2], out_data, A); 
AddSub AS( ctrlsel[1], A, out_data, Gin);
Register RegG( clk, rst, ctrlsel[0], Gin, G); //12


always_comb  begin
  case(CTime)
	T0: begin 
		IRen = 0;
		ctrlsel = 'b0;
		Rx = 0; Ry = 0;
		Done = 0;
	    end
	T1: begin 
		IRen = 1;
  	    	case(IRctrl)
		   3'b000:  begin
				ctrlsel = 'b0;
				Rx = 'b1;
				ctrlsel[20:13] = xRegSel;    //Selecting Mux
				Ry = 'b1;		    //To Feed the value

			    end

		   3'b001: begin 
				ctrlsel = 'b0;
				Rx = 0; Ry = 0;
				ctrlsel[11] = 'b1;

			    end				

		   3'b010:  begin
				ctrlsel = 'b0;
				Rx = 'b1;
				Ry = 'b1;
				ctrlsel[20:13] = xRegSel;    //Selecting Mux
				ctrlsel[2] = 'b1;    	    //Selecting Reg A
			    end
		   3'b011:  begin
				ctrlsel = 'b0;
				Rx = 'b1;
				Ry = 'b1;
				ctrlsel[20:13] = xRegSel;
				ctrlsel[2] = 'b1;
			    end
		   default: begin
				ctrlsel = 'b0;
				Rx = 0; Ry = 0;
				Done = 0;
		   end
		endcase
	    end
	T2: begin 
		IRen = 1;
  	    	case(IRctrl)

		   3'b000:  begin
				ctrlsel[10:3] = yRegSel;    //Selecting Reg

			    end
		   3'b001:   begin	
				Rx = 'b1;		    //To Feed the value
				ctrlsel[10:3] = xRegSel;    //Selecting Reg
			    end
		   3'b010:  begin
				ctrlsel[20:13] = yRegSel;    //Selecting Mux
				ctrlsel[1] = 'b1;    	    //Adding
				ctrlsel[0] = 'b1;    	    //Selecting Reg G
			    end
		   3'b011:  begin

				ctrlsel[20:13] = yRegSel;    //Selecting Mux
				ctrlsel[1] = 'b0;    	    //Adding
				ctrlsel[0] = 'b1;    	    //Selecting Reg G
			    end
		   default: begin
				ctrlsel = 'b0;
				Rx = 0; Ry = 0;
				Done = 0;
		   end
		endcase
	    end
	T3: begin 
		IRen = 1;
  	    	case(IRctrl)
		   3'b000:  begin
				Done = 1;
				ctrlsel = 'b0;
				Rx = 0; Ry = 0;
			    end
		   3'b001:   begin	
				ctrlsel = 'b0;
				ctrlsel[20:13] = xRegSel;    //Selecting Mux		
				Bus = out_data; Done = 1;
			    end
		   3'b010:  begin
				ctrlsel[20:13] = 0;    //Selecting Mux				
				ctrlsel[12] = 'b1;    	    //Selecting Mux G
				Bus = out_data;
				Done = 1;
			    end
		   3'b011:  begin
				ctrlsel[20:13] = 0;    //Selecting Mux				
				ctrlsel[12] = 'b1;    	    //Selecting Mux G
				Bus = out_data;
				Done = 1;
			    end
		   default: begin
				ctrlsel = 'b0;
				Rx = 0; Ry = 0;
				Done = 0;
		   end
		endcase
	    end
	default: begin
			ctrlsel = 'b0;
			IRen = 0;
			Rx = 0; Ry = 0;
				Done = 0;
		 end
  endcase
end

endmodule





//000-000-000-100-001-000-000

//0-000-000-00100000000000
//0_000_000_001_000_010_000_000
//20 19  16  13  10   7   4   0
