/////////////////////////////////////////////////////////////////

module counter_block_std(Y, clk, Reset, start_val); 
input clk, Reset;
input [7:0] start_val;
output reg [7:0] Y;

always @(posedge clk)
	begin
		if (Reset==1'b1)
				Y <= start_val;
		else 
			 //This implementation is x8+x4+x3+x2+1
			 Y <= {Y[6], Y[5], Y[4], Y[3], Y[2], Y[1], Y[0], (Y[7]^Y[3]^Y[2]^Y[1])}; 				  			
	end
	
endmodule
/////////////////////////////////////////////////////////////////
module counter_block_modular(Y, clk, Reset, start_val); 
input clk, Reset;
input [7:0] start_val;
output reg [7:0] Y;

always @(posedge clk)
	begin
		if (Reset==1'b1)
				Y <= start_val;
		else 
			 //This implementation is x8+x4+x3+x2+1
			 Y <= {Y[6], Y[5], Y[4], (Y[7]^Y[3]), (Y[7]^Y[2]), (Y[7]^Y[1]),Y[0], Y[7]}; 				  			
	end
	
endmodule