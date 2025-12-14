///////////////////////////////////////////////////////////////
module insertionsort(clk, reset, enable, D_in);
	input reset, clk, enable;
	input [7:0] D_in;
	
	wire flag1, flag2, flag3, flag4, flag5, flag6, flag7, flag8, flag9, flag10, flag11, flag12, flag13, flag14, flag15, flag16;
	wire [7:0] current1, current2, current3, current4, current5, current6, current7, current8, current9, current10, current11, current12, current13, current14, current15, current16;
	
	special_register left_inst1(clk, enable, reset, current1, flag1, D_in, 8'b0000_0000, 1'b0);
	special_register inst2(clk, enable, reset, current2, flag2, D_in, current1, flag1);
	special_register inst3(clk, enable, reset, current3, flag3, D_in, current2, flag2);
	special_register inst4(clk, enable, reset, current4, flag4, D_in, current3, flag3);
	special_register inst5(clk, enable, reset, current5, flag5, D_in, current4, flag4);
	special_register inst6(clk, enable, reset, current6, flag6, D_in, current5, flag5);
	special_register inst7(clk, enable, reset, current7, flag7, D_in, current6, flag6);
	special_register inst8(clk, enable, reset, current8, flag8, D_in, current7, flag7);
	special_register inst9(clk, enable, reset, current9, flag9, D_in, current8, flag8);
	special_register inst10(clk, enable, reset, current10, flag10, D_in, current9, flag9);
	special_register inst11(clk, enable, reset, current11, flag11, D_in, current10, flag10);
	special_register inst12(clk, enable, reset, current12, flag12, D_in, current11, flag11);
	special_register inst13(clk, enable, reset, current13, flag13, D_in, current12, flag12);
	special_register inst14(clk, enable, reset, current14, flag14, D_in, current13, flag13);
	special_register inst15(clk, enable, reset, current15, flag15, D_in, current14, flag14);
	special_register inst16(clk, enable, reset, current16, flag16, D_in, current15, flag15);
	
endmodule




////////////////////////////////////////////////////////////////////////////////////////////////
module special_register(clk, enable, reset, current_data, comp_flag, D_in, data_from_left, comp_flag_from_left);
input clk, reset, enable, comp_flag_from_left;
input [7:0] D_in, data_from_left;
output reg [7:0] current_data;

output wire comp_flag;
reg [7:0] sel_data;

always@(posedge clk)
begin
    if(reset==1'b1)
    begin
        current_data <= 8'b1111_1111;
    end
    else
    begin
    	if(enable == 1'b1)
    	begin
    		current_data <= sel_data;
    	end        
    end
end

assign comp_flag = (current_data >= D_in)?1'b1:1'b0;

always@(*)
begin
	if((comp_flag_from_left==1'b1) &&(comp_flag==1'b1))
	begin
		sel_data = data_from_left;
	end
	else if((comp_flag_from_left==1'b0) &&(comp_flag==1'b1))
	begin
		sel_data = D_in;
	end
	else
	begin
		sel_data = current_data;
	end
end

endmodule



