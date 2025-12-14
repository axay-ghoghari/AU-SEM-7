module Bit_Serial_Adder(clk, reset, load, enb_shifter, Operand1, Operand2, Sum, cout);
input clk, reset, load, enb_shifter;
input [3:0] Operand1, Operand2;
output [3:0] Sum;
output cout;

wire lsbbit_operand1, lsbbit_operand2;
wire [3:0] ShiftedY1, ShiftedY2;
wire temp_sum,temp_carryout,temp_carryin;

right_shifter_rotater_register inst1(Operand1, clk, enb_shifter, reset, load, ShiftedY1, lsbbit_operand1);
right_shifter_rotater_register inst2(Operand2, clk, enb_shifter, reset, load, ShiftedY2, lsbbit_operand2);
right_shifter_register_with_input inst3(4'b0000, clk, enb_shifter, reset, load, Sum, temp_sum);
onebit_full_adder inst5(temp_sum, temp_carryout, lsbbit_operand1, lsbbit_operand2, temp_carryin);
D_FF inst4(clk, temp_carryout, reset, temp_carryin);

assign cout = temp_carryout;

endmodule

/////////////////////////////////////////////////////////////////////////////////////////
module right_shifter_rotater_register(A, clk, enb_shifter, reset, load, ShiftedY, lsbbit);
input [3:0] A;
input clk, load, reset, enb_shifter;
output reg [3:0] ShiftedY;
output wire lsbbit;

assign lsbbit = ShiftedY[0];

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
        
        ShiftedY <= {ShiftedY[0], ShiftedY[3:1]};
    end
    
end   
    
endmodule
/////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////////////////////////
module right_shifter_register_with_input(A, clk, enb_shifter, reset, load, ShiftedY, msbin);
input [3:0] A;
input msbin;
input clk, load, reset, enb_shifter;
output reg [3:0] ShiftedY;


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
        ShiftedY <= {msbin, ShiftedY[3:1]};
    end
    
end   
    
endmodule
/////////////////////////////////////////////////////

module D_FF(clk, D, reset, Q);
input clk, D, reset;
output Q;
reg Q;

always @(posedge clk)
	begin
		case (reset)
			1'b0:
				Q<=D;
			1'b1:
				Q <= 1'b0;
		endcase	
				
	end
	
endmodule

///////////////////////////////////////////////////////////////
module onebit_full_adder(sum, carryout, x, y, carryin);
	input carryin, x, y;
	output carryout, sum;
		
	assign sum = carryin^(x^y);
	assign carryout = ((x^y)&carryin) | (x&y);	
	
endmodule