module insertionsort_tb();

reg clk, reset, enable;
reg [7:0] D_in;
	
///Instances/////
insertionsort inst1(clk, reset, enable, D_in);

initial
begin
	clk=0; reset = 0; D_in = 8'b0000_0000; 
	#10 reset = 1; D_in = 8'b0000_0000;
	#110 reset = 0; enable = 1; D_in = 8'b0000_0001;
	#100 reset = 0; enable = 1; D_in = 8'b1000_0000;
	#100 reset = 0; enable = 1; D_in = 8'b0001_0000;
	#100 reset = 0; enable = 1; D_in = 8'b0000_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0000_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0000_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0000_1000;
	#100 reset = 0; enable = 1; D_in = 8'b1001_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0010_0011;
	#100 reset = 0; enable = 1; D_in = 8'b1000_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0100_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0110_0011;
	#100 reset = 0; enable = 1; D_in = 8'b1110_0011;
	#100 reset = 0; enable = 1; D_in = 8'b0100_0000;
	#100 reset = 0; enable = 1; D_in = 8'b0000_0000;
	#100 reset = 0; enable = 1; D_in = 8'b0111_1111;
	#100	$finish;
end


always
begin
	#50 clk=1;
	#50 clk=0;
end


endmodule