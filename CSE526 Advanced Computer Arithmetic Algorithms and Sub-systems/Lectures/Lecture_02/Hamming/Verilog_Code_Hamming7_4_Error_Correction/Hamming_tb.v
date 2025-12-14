module Hamming74_tb();
reg [3:0] M;
reg [6:0] Tnoisy;

wire [2:0] Syndrome;
wire [6:0] Tcorrected;
wire [3:0] Mfinal; 

wire [6:0] Tsent;

hamming74_sender inst1(M, Tsent);
hamming74_receiver inst2(Tnoisy, Syndrome, Tcorrected, Mfinal);

initial 
begin

#0 M = 4'b0000; Tnoisy = 7'b0001011;
#10 M = 4'b0110; Tnoisy = 7'b0111000^(7'b0000000);
#10 M = 4'b0110; Tnoisy = 7'b0111000^(7'b0000100);
#10 M = 4'b0110; Tnoisy = 7'b0111000^(7'b0000010);
#10 M = 4'b0110; Tnoisy = 7'b0111000^(7'b1000000);


#10 $finish;	
end

endmodule