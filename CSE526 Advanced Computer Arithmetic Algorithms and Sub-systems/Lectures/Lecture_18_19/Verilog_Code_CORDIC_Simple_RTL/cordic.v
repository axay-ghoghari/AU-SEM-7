module cordic(count, clk, Reset); 
input clk, Reset;
output wire [3:0]count;

reg signed [23:0] Asyn_ROM_memory_tan_inv [0:15]; //FP(8,16)
reg signed [23:0] FF_x; //FP(4,20)
reg signed [23:0] FF_y;  //FP(4,20)
reg signed [23:0] FF_z; //FP(8,16)   
reg signed [23:0] temp_x; //FP(4,20)
reg signed [23:0] temp_y;  //FP(4,20)
reg signed [23:0] temp_z, ROM_angle; //FP(8,16)

reg signed [23:0] shifted_x, shifted_y;
parameter max_val = 4'b1111;

counter_block inst1(count, clk, Reset, max_val);

////////We are artificially/virtually loading tha angles table in the ROM variable
initial
begin
    $readmemb("memory.dat", Asyn_ROM_memory_tan_inv);
end                                            

///After several iterations/// the answer in z in FXP (8,16), will approximately be angle:  11.59 degrees




///////////////Combinational block///////////////
////VECTORING MODE ONLY/////////////////////
always @(*)
	begin
	    shifted_y = FF_y>>>count;
	    shifted_x = FF_x>>>count;
	    
	    ROM_angle = Asyn_ROM_memory_tan_inv[count]; 
	      
		if(FF_y<0)
		begin
			temp_x = FF_x - shifted_y;
			temp_y = FF_y + shifted_x;
			temp_z = FF_z - ROM_angle;
		end
		else 
		begin 
			temp_x = FF_x + shifted_y;
			temp_y = FF_y - shifted_x;
			temp_z = FF_z + ROM_angle;
		end
	end




///////////Register///FFs//////////////////////////////////////////////////////
always @(posedge clk)
	begin
		if (Reset==1'b1)
		begin
			FF_x <= 24'b000011111010010111100011;         ///0.977999  Initial value
    		FF_y <= 24'b000000110100111111011111;         ///0.206999  Initial value
    		FF_z <= 24'b000000000000000000000000;         ///zero 
		end
		else 
		begin
			FF_x <= temp_x;
    		FF_y <= temp_y;
    		FF_z <= temp_z; 
		end					  			
	end
	
endmodule
//////////////////////////////////////////////////////////////////




////////COUNTER////////////////////////////////
module counter_block(Y, clk, Reset, max_val); 
input clk, Reset;
input [3:0]max_val;
output reg [3:0] Y;

always @(posedge clk)
	begin
		if (Reset==1'b1)
				Y <= 4'b0000;
		else 
			if(Y==max_val)
		      Y <= max_val;
		   else
            Y <= Y + 4'b0001;				  			
	end
	
endmodule
/////////////////////////////////////////////////////////////////
