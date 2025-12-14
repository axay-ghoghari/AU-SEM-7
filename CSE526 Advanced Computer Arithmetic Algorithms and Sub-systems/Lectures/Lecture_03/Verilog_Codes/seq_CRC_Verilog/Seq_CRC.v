module CRC_Seq_sender_or_receiver(P12bit, Rem, reset, clk);
input clk, reset;
input [11:0] P12bit;
output wire [3:0] Rem;

wire [3:0] count;
wire [11:0] val2load, Contents;
wire [4:0] A, B, C;
wire load;

shiftregister12bit inst1(val2load, clk, reset, load, Contents);
counter_block inst3(count, clk, reset, 4'b1001);
XOR5bit inst5(A, B, C);

assign val2load = (count == 4'b0000)? P12bit : {C[3:0], Contents[6:0], 1'b0};
assign A = Contents[11:7];
assign B = (Contents[11]==1'b1)? 5'b10011 : 5'b00000;

assign load = ((count >= 4'b0000) && (count <= 4'b1000))? 1'b1 : 1'b0;

assign Rem = Contents[11:8]; 

endmodule 


/////////////////////////////////////////////////////////////////////////////////
module shiftregister12bit (val_to_be_loaded, clk, reset, load, Contents);
input [11:0] val_to_be_loaded;
input clk, load, reset;
output reg [11:0] Contents;

always @(posedge clk)
begin
    if(reset == 1'b1)
    begin
        Contents <=0;
    end
    else if(load == 1'b1)
    begin
        Contents <= val_to_be_loaded;
    end        
end   
    
endmodule
/////////////////////////////////////////////////////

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


/////////////////////////////////////////////////////

module XOR5bit(A, B, C); 
input [4:0] A, B;
output wire [4:0] C;

	assign C = A^B; 
	
endmodule       




