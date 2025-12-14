module CRC_LFSR_sender_or_receiver(P, R, reset, clk);
input clk, reset;
input [11:0] P;
output wire [3:0] R;
           
reg load;
wire [11:0] shiftedP;
wire msbbit;
wire [3:0] count;
wire [3:0] tempR;
reg enb_shifter, enb_LFSR;

LFSR_modular inst1(tempR, clk, reset, 4'b0000, enb_LFSR, msbbit); 
left_shifter_register inst2(P, clk, enb_shifter, reset, load, shiftedP, msbbit);
counter_block inst3(count, clk, reset, 4'd14);

assign R = (count >= 4'd13)? tempR : 4'b0;


always @(*)
begin
    if(count == 1'b0)
        load = 1'b1;
    else
        load = 1'b0;
    
end



always @(*)
begin
    if(count >=1 && count<13)
        enb_shifter = 1'b1;
    else
        enb_shifter = 1'b0;
    
end

always @(*)
begin    
    if(count >=1 && count <13)
        enb_LFSR = 1'b1;
    else
        enb_LFSR = 1'b0;
   
end



endmodule 


/////////////////////////////////////////////////////////////////
module LFSR_modular(Y, clk, reset, reset_val, enb_LFSR, inp); 
input clk, reset, inp, enb_LFSR;
input [3:0] reset_val;
output reg [3:0] Y;

always @(posedge clk)
	begin
		if (reset==1'b1)
				Y <= reset_val;
		else if(enb_LFSR==1'b1)
			 //This implementation is x4+x1+1
			 Y <= {Y[2], Y[1], (Y[3]^Y[0]), (Y[3]^inp)}; 				  			
	end
	
endmodule
////////////////////////////////////////////////////




module left_shifter_register(A, clk, enb_shifter, reset, load, ShiftedY, msbbit);
input [11:0] A;
input clk, load, enb_shifter, reset;
output reg [11:0] ShiftedY;
output wire msbbit;


assign msbbit = ShiftedY[11];

always @(posedge clk)
begin
    if(reset == 1'b1)
    begin
        ShiftedY <=0;
    end
    else if(load == 1'b1)
    begin
        ShiftedY <= A;
    end
    else if(enb_shifter == 1'b1)
    begin
        ShiftedY <= {ShiftedY[10:0], ShiftedY[11]};
    end
    
end   
    
endmodule
/////////////////////////////////////////////////////

module counter_block(count, clk, Reset, max_val); 
input clk, Reset;
input [3:0]max_val;
output reg [3:0] count;

always @(posedge clk)
	begin
		if (Reset==1'b1)
				count <= 4'b0000;
		else if(count<max_val)
		      count <= count +4'b0001;				  			
	end
	
endmodule


