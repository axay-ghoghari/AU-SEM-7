module CRC_sender_or_receiver(P, G, R);
input [11:0] P;
input [4:0] G;
output wire [3:0] R;

wire [4:0] temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8;

assign R = temp8[3:0];

assign temp1 = (P[11]&G[4]==1'b1)? (P[11:7]^G):(P[11:7]^5'b00000);
assign temp2 = (temp1[3]&G[4]==1'b1)? ({temp1[3:0],P[6]}^G):({temp1[3:0],P[6]}^5'b00000);	
assign temp3 = (temp2[3]&G[4]==1'b1)? ({temp2[3:0],P[5]}^G):({temp2[3:0],P[5]}^5'b00000);	
assign temp4 = (temp3[3]&G[4]==1'b1)? ({temp3[3:0],P[4]}^G):({temp3[3:0],P[4]}^5'b00000);	
assign temp5 = (temp4[3]&G[4]==1'b1)? ({temp4[3:0],P[3]}^G):({temp4[3:0],P[3]}^5'b00000);	
assign temp6 = (temp5[3]&G[4]==1'b1)? ({temp5[3:0],P[2]}^G):({temp5[3:0],P[2]}^5'b00000);	
assign temp7 = (temp6[3]&G[4]==1'b1)? ({temp6[3:0],P[1]}^G):({temp6[3:0],P[1]}^5'b00000);	
assign temp8 = (temp7[3]&G[4]==1'b1)? ({temp7[3:0],P[0]}^G):({temp7[3:0],P[0]}^5'b00000);	

endmodule


