module nr(clk, reset, D, X); 
input clk, reset;
input signed [11:0] D; 		//FXP(4,8) Signed
output reg signed [11:0] X; //FXP(4,8) Signed


reg signed [23:0] temp1;
wire signed [23:0] two_cons;
reg signed [24:0] temp2;
reg signed [36:0] temp3;


assign two_cons = 24'b0000_0010_0000_0000_0000_0000;  //////[23:16,15:0]


////////Register///FFs//////////////////////////////
always @(posedge clk)
begin
    if (reset==1'b1)
       X <= 12'b000110000000; //Xo = initial value  = 1.5
    else
       X <= temp3[27:16];   //Truncating from both sides around the binary point to create FXP(4,8) Signed
end


/////////CombinationalBlock///////////////////////////////
always @(*)
	begin
		temp1 = D*X; //////   [11:8,7:0]x[11:8,7:0]=[23:16,15:0]   ///Let the answer expand
		temp2 = two_cons - temp1; //////[24:16,15:0]               ///Let the answer expand
		temp3 = X*temp2; /////     [11:8,7:0]x[24:16,15:0]=[36:24,23:0]  ///Let the answer expand
   end
endmodule
/////////////////////////////////////////////////////////////////
