module a_fifo(d_out,f_full_flag,f_empty_flag,d_in,r_en,w_en,r_clk,w_clk,reset);

   parameter f_width=8; //FIFO width
   parameter f_depth=16; //FIFO depth
   parameter f_ptr_width=5; //because depth =16;
  
   output reg [f_width-1:0] d_out; 
   output f_full_flag,f_empty_flag;

   input [f_width-1:0] d_in;
   input r_en,w_en,r_clk,w_clk;
   input reset;

//internal registers,wires

   wire [f_ptr_width-1:0] r_ptr,w_ptr;
   reg r_next_en,w_next_en;
   reg [f_width-1:0] f_memory[f_depth-1:0];

assign f_full_flag  =(r_ptr[4]!=w_ptr[4])&&(r_ptr[3:0] == w_ptr[3:0]); //assign FIFO status
assign f_empty_flag =(r_ptr[4]==w_ptr[4])&&(r_ptr[3:0] == w_ptr[3:0]);





//---------------------------------------------------------

always @(posedge w_clk) //write to memory
begin
   if(w_en) 
   begin

      if(!f_full_flag)
         f_memory[w_ptr[f_ptr_width-2:0]]<=d_in; 
   end
end

//---------------------------------------------------------

always @(posedge r_clk) //read from memory
begin
   if(reset)
      d_out<=0; //f_memory[r_ptr];
   else if(r_en) 
   begin
      if(!f_empty_flag)
         d_out<=f_memory[r_ptr[f_ptr_width-2:0]]; 
   end
   else 
	d_out<=0;
end

//---------------------------------------------------------

//---------------------------------------------------------

always @(*) //after empty flag activated fifo read counter should not increment;
begin 
   if(r_en && (!f_empty_flag))
      r_next_en=1;
    else 
       r_next_en=0;
end

//--------------------------------------------------------

always @(*) //after full flag activated fifo write counter should not increment;
begin 
   if(w_en && (!f_full_flag))
      w_next_en=1;
   else 
      w_next_en=0;
end

//---------------------------------------------------------

//instantiate address counters 
b_counter r_b_counter(r_ptr,reset,r_clk,r_next_en);
b_counter w_b_counter(w_ptr,reset,w_clk,w_next_en);

endmodule







/////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////

module b_counter(c_out,c_reset,c_clk,en);

parameter c_width=5; //counter width
output reg [c_width-1:0] c_out; 
input c_reset,c_clk,en;

always @(posedge c_clk or posedge c_reset)
begin
   if (c_reset)
      c_out <= 0;
   else if(en)
      c_out <= c_out + 1;
end
endmodule

//===========================================================

