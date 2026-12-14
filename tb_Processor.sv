module tb_Processor();
   logic clk = 0, rst = 0, Run = 0;
   logic [8:0] Din;
   wire [8:0] Bus;
   wire Done;

Processor   dut(clk, rst, Run, Din, Bus, Done);

always #5 clk = ~ clk;

initial begin
$monitor("R0 %b \nR1 %b \nR2 %b \nR3 %b \nR4 %b \nR5 %b \nR6 %b \nR7 %b \nGin %b \nA %b \nG %b \nout_data %b Done %b \nclk %b, rst %b, Run %b, Din %b Bus %b  \nCTime %b, NTime %b  \n\n\n", 
dut.R0, dut.R1, dut.R2, dut.R3, dut.R4, dut.R5, dut.R6, dut.R7, 
dut.Gin, dut.A, dut.G, dut.out_data, Done,
clk, rst, Run, Din, Bus, 
dut.CTime, dut.NTime);

#10 rst = 1;

#30 rst = 0;

#20 Run = 0;
$display("\t \t \t Starting Imedidate Move \n");
#20 Run = 1; Din = 9'b001_100_110;
#200;
$display("\t \t \t Starting Register Move \n");
#70 Run = 1; Din = 9'b000_100_110;
#250;
$display("\t \t \t adding \n");
#70 Run = 1; Din = 9'b010_100_110;
#200;

$display("\t \t \t subing \n");
#70 Run = 1; Din = 9'b011_110_100;
#200;

#200 $stop;
end



endmodule
