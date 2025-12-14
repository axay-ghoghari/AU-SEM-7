
/////////////////////////////
module adder_param_tb();

reg cin;
reg [3:0] A;
reg [3:0] B;
wire [3:0] Sum;
wire carryout;

//addern_method1   #(4) inst1(cin, A, B, Sum, carryout);
addern_method2   #(4) inst1(cin, A, B, Sum, carryout);



///////
integer i,j;

initial
begin
	
	 
	for(i=0; i<16;i=i+1)
	begin
		for(j=0; j<16;j=j+1)
		begin
			#10 A = i[3:0]; B = j[3:0]; cin=0;
		end
	end

	for(i=0; i<16;i=i+1)
	begin
		for(j=0; j<16;j=j+1)
		begin
			#10 A = i[3:0]; B = j[3:0]; cin=1'b1;
		end
	end


	#10	$finish;
end

endmodule