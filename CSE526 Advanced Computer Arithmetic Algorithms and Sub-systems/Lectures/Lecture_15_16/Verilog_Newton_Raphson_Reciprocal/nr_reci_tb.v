module nr_tb();
reg clk, reset;
reg signed [11:0] D;
wire signed [11:0] X;


nr inst1(clk, reset, D, X); 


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
    
    
    
//     reset = 0; D = 12'b0000_1100_0000; //0.75
//#10  reset = 1; D = 12'b0000_1100_0000;
//#100 reset = 0; D = 12'b0000_1100_0000;

    
    
//D = 0.9825 (which quantizes to 0.98046875); We get answer as 1/sqrt(D) = '000100000101' = 1.0195
     reset = 0; D = 12'b000011111011; //D = 0.9825
#10  reset = 1; D = 12'b000011111011;
#100 reset = 0; D = 12'b000011111011;


#1400 $finish;	
end

endmodule