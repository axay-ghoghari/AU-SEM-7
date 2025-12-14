module hamming74_sender(M, Tsent);
input [3:0] M;
output wire [6:0] Tsent;

wire p1, p2, m3, p4, m5, m6, m7;

assign m3 = M[0];
assign m5 = M[1];
assign m6 = M[2];
assign m7 = M[3];
assign Tsent = {m7, m6, m5, p4, m3, p2, p1};
assign p1 = ~(m3^m5^m7); //whole group has odd parity
assign p2 = ~(m3^m6^m7); //whole group has odd parity
assign p4 = ~(m5^m6^m7); //whole group has odd parity

endmodule
/////////////////////////////////////////////////////



module hamming74_receiver(Tnoisy, Syndrome, Tcorrected, Mfinal);
input [6:0] Tnoisy;
output reg [6:0] Tcorrected;
output wire [2:0] Syndrome;
output reg [3:0] Mfinal;

wire p1, p2, m3, p4, m5, m6, m7;
wire newp1, newp2, newm3, newp4, newm5, newm6, newm7;
reg [7:0] temp;

assign {m7, m6, m5, p4, m3, p2, p1} = Tnoisy;
assign {newm7, newm6, newm5, newp4, newm3, newp2, newp1} = Tcorrected;
assign Syndrome[0] = ~(p1^m3^m5^m7); //whole group has odd parity
assign Syndrome[1] = ~(p2^m3^m6^m7); //whole group has odd parity
assign Syndrome[2] = ~(p4^m5^m6^m7); //whole group has odd parity

always@(*)
begin
   temp = 8'b0000_0001<<Syndrome;
   Tcorrected = Tnoisy ^ temp[7:1];   
   Mfinal =  {newm7, newm6, newm5, newm3} ;
end

endmodule
