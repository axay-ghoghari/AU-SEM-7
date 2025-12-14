module Counter_tb();
reg clk, Reset;
reg [7:0] start_val2;
wire [7:0] Ystd, Ymod; 

counter_block_std inst2(Ystd, clk, Reset, start_val2);
counter_block_modular inst3(Ymod, clk, Reset, start_val2); 

//////////Method 2//////////////
always
begin
	#50 clk = 1'b0;
	#50 clk = 1'b1;
end
//////////////////////////////
/////////////////////////////////


initial 
begin

start_val2 = 8'b1000_0000;
	
#10 	Reset = 1'b1;
#100 Reset = 1'b0;
#300000 $finish;	
end

endmodule