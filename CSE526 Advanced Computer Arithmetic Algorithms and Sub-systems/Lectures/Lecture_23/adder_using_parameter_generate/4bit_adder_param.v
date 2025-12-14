module addern_method1(carryin, A, B, S, carryout);
	parameter n = 32;
	input carryin;
	input [n-1:0] A, B;
	output wire [n-1:0] S;
	output wire carryout;
	wire [n:0] C;
	
	
	assign carryout = C[n];
	assign C[0] = carryin;
	
	genvar i;
	generate
	for (i = 0; i < n; i = i+1)
	begin
		assign	{C[i+1], S[i]} = A[i] + B[i] + C[i];
 	end
 	endgenerate
	

endmodule
//////////////////////////////////////////////
module addern_method2(carryin, A, B, S, carryout);
	parameter n = 32;
	input carryin;
	input [n-1:0] A, B;
	output wire [n-1:0] S;
	output wire carryout;
	wire [n:0] C;
	
	
	assign carryout = C[n];
	assign C[0] = carryin;
	
	genvar i;
	generate
	for (i = 0; i < n; i = i+1)
	begin
		FA myinst(C[i], A[i], B[i], S[i], C[i+1]);
 	end
 	endgenerate
	

endmodule
/////////////////////////////////////////////////////////

module adderCSA(CinV, A, B, S, CoutV);
	parameter n = 32;
	input [n-1:0] CinV, A, B;
	output wire [n-1:0] S, CoutV;
	

	genvar i;
	generate
	for (i = 0; i < n; i = i+1)
	begin
		FA myinst(CinV[i], A[i], B[i], S[i], CoutV[i]);
 	end
 	endgenerate
	

endmodule

/////////////////////////////////////////////////////////

module FA(cin, A, B, S, cout);
	input cin, A, B;
	output wire S, cout;
	
	assign {cout, S} = cin + A + B;
	
endmodule