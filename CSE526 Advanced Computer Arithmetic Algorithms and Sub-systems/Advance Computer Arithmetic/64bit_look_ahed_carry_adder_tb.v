module carry_adder_look_ahed_adder_64_bit_testbench();
reg [63:0] A, B;
reg Cin;
wire Cout, G, P;
wire [63:0] Sum;
integer fd, i;
wire check; 
Carry_look_Adder_64_bit inst1(A, B, Cin, Sum,P,G,Cout);
parameter slot = 1000;
wire  [63:0] SumExpected;
wire  CoutExpected, flagS, flagC;
assign {CoutExpected, SumExpected} = A + B + Cin;
assign check= (SumExpected == Sum && CoutExpected == Cout)? 1'b1: 1'b0;
initial
	begin

		fd = $fopen("out_temp.csv");
		$fmonitor(fd, "%d, %b, %b ,%b, %b ,%b,%b", $time,A,B,Cin, Sum, Cout,check);
	for(i=0; i<1000000000; i = i+1)
	begin
			#slot Cin = $random%2; A[30:0] = $random%(2147483648); A[61:31] = $random%(2147483648); A[63:62] = $random%(4); B[30:0] = $random%(2147483648); B[61:31] = $random%(2147483648); B[63:62] = $random%(4); 
	end		

	
		#slot $fclose(fd);	
		#slot $stop;
	end
endmodule
