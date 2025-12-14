module CRC_LFSR_tb();
reg clk, reset;
reg [11:0] P;
wire [3:0] R; 

CRC_LFSR_sender_or_receiver inst1(P, R, reset, clk);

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
P = 12'b1001_1011_0000; //Generate Check-sum
//P = 12'b1001_1010_0101; //Error in 4th bit
	
#40 	reset = 1'b1; 
#100 reset = 1'b0;  




#1480 $finish;	
end

endmodule