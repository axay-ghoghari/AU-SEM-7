module tb_fifo();


parameter f_width=8;
parameter f_depth=16;

wire [f_width-1:0] d_out;
wire f_full_flag,f_empty_flag;

reg [f_width-1:0] d_in;
reg r_en,w_en,r_clk,w_clk;
reg reset;

a_fifo inst1(d_out,f_full_flag,f_empty_flag,d_in,r_en,w_en,r_clk,w_clk,reset);




initial 
begin
	d_in = 8'd0; r_en = 0; w_en = 0; reset = 0;
#10 	d_in = 8'd0; r_en = 0; w_en = 0; reset = 1;
#100  d_in = 8'd0; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd20; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd20; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd21; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd21; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd22; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd22; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd23; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd23; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd24; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd24; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd25; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd25; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd26; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd26; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd27; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd27; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd28; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd28; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd29; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd29; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd30; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd30; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd31; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd31; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd32; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd32; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd33; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd33; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd34; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd34; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd35; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd35; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd36; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd36; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd37; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd37; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd38; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd38; r_en = 0; w_en = 0; reset = 0;

////////////////////////////

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd39; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd39; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd40; r_en = 0; w_en = 1; reset = 0;
#50	d_in = 8'd40; r_en = 0; w_en = 0; reset = 0;


#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;


#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd13; r_en = 1; w_en = 0; reset = 0;
#50	d_in = 8'd13; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd88; r_en = 1; w_en = 1; reset = 0;
#50	d_in = 8'd88; r_en = 0; w_en = 0; reset = 0;

#50	d_in = 8'd99; r_en = 1; w_en = 1; reset = 0;
#50	d_in = 8'd99; r_en = 0; w_en = 0; reset = 0;


#500 $finish;	
end

//////////clock//////////////
always
begin
	#50 r_clk = 1'b0;
	#50 r_clk = 1'b1;
end
//////////////////////////////
//////////clock//////////////
always
begin
	#50 w_clk = 1'b0;
	#50 w_clk = 1'b1;
end
//////////////////////////////
/////////////////////////////////

endmodule

