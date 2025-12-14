module testbench8bitRCA();

reg [7:0] A, B;
reg Cin;

parameter slot = 1000;
wire [7:0] Sum, SumExpected;
wire Cout, CoutExpected, flagS, flagC;

eightbitRCA inst1(A, B, Cin, Sum, Cout);


assign {CoutExpected, SumExpected} = A + B + Cin;
assign flagS = (SumExpected == Sum)? 1'b1: 1'b0;
assign flagC = (CoutExpected == Cout)? 1'b1: 1'b0;


integer i;
integer fd;      

initial
begin


fd = $fopen("Our_Data.txt");
$fmonitor(fd, "t=%d, Sum=%b,  Cout=%b\n", $time, Sum,  Cout);

   A = 0; B = 0; Cin=0;

/*   for(i=0; i<131072; i=i+1)
   begin
	   #slot  Cin = i[16]; A = i[15:8]; B = i[7:0]; 
   end


   for(i=0; i<131072; i=i+1)
   begin
	   #slot   A = i[16:9]; B = i[8:1]; Cin = i[0]; 
   end
*/



	#slot A = 8'b00000000; B = 8'b11111111; Cin=0;
	#slot A = 8'b00000000; B = 8'b11111111; Cin=1;
	#slot A = 8'b00000000; B = 8'b11111111; Cin=0;
	
	#slot A = 8'b00000000; B = 8'b11111111; Cin=0;
	#slot A = 8'b00000001; B = 8'b11111111; Cin=0;
	#slot A = 8'b00000000; B = 8'b11111111; Cin=0;
	
   
   #slot $fclose(fd);
   #slot $finish;
end


endmodule