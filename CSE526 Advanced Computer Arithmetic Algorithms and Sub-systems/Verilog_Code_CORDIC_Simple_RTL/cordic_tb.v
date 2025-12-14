module cordic_tb();
reg clk, Reset;
wire [3:0]count; 

cordic inst1(count, clk, Reset);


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
#5 	Reset = 1'b1;
#100 Reset = 1'b0;
#2000 $finish;	
end

endmodule