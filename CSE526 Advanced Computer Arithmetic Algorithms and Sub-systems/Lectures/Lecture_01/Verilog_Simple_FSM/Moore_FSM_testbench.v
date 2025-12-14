module Moore_FSM_tb();

reg clk;
reg Reset, w;
wire [1:0] present_state_method;
wire z;


Moore_FSM_Method2 inst2(clk, Reset, w, z, present_state_method);


initial
begin


	Reset = 1'b0; w = 1'b0;
	#70 Reset = 1'b1; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b1;
	#100 Reset = 1'b0; w = 1'b0;
	#100 Reset = 1'b0; w = 1'b1;
	#50 $stop;
end





/////////Method 2//////////////
always
begin
	#50 clk = 1'b0;
	#50 clk = 1'b1;
end
//////////////////////////////

endmodule



////FYI// incase we want to print/save the the singal values
//	$monitor("t=%d, z=%b,  present_state_method2=%b\n", $time, z,  present_state_method);

//	fd = $fopen("Our_Data.txt");
//	$fmonitor(fd, "t=%d, z=%b,  present_state_method2=%b\n", $time, z,  present_state_method);
// #100 $fclose(fd); 
