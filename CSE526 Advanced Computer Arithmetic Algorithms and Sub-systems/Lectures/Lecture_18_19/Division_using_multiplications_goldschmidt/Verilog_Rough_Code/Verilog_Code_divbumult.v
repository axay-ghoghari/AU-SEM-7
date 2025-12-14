/////////////////////////////
module DivisionusingMultiplication_tb();

wire [16:0] N0, N1, N2, N3;
wire [16:0] D0, D1, D2, D3;
wire [16:0] R0, R1, R2, R3;

wire [33:0] tempN1, tempD1, tempN2, tempD2, tempN3, tempD3;

///We wish to do N0/D0  = Quotient  /////////

assign N0 = 17'b0_0110_1000_0000_0000;
assign D0 = 17'b0_1100_0000_0000_0000;
assign R0 = ~D0 + 17'b0_0000_0000_0000_0001;

//iteration1

assign tempN1 = N0*R0;
assign N1 = tempN1[32:16];
assign tempD1 = D0*R0;
assign D1 = tempD1[32:16];
assign R1 = ~D1 + 17'b0_0000_0000_0000_0001;

//iteration2
assign tempN2 = N1*R1;
assign N2 = tempN2[32:16];
assign tempD2 = D1*R1;
assign D2 = tempD2[32:16];
assign R2 = ~D2 + 17'b0_0000_0000_0000_0001;

//iteration3
assign tempN3 = N2*R2;
assign N3 = tempN3[32:16]; ///This will be the Quotient
assign tempD3 = D2*R2;
assign D3 = tempD3[32:16];      ///This will eventually go to 0.1111111111111.....)
assign R3 = ~D3 + 17'b0_0000_0000_0000_0001;


initial
begin
	#100 $finish;

end  


endmodule