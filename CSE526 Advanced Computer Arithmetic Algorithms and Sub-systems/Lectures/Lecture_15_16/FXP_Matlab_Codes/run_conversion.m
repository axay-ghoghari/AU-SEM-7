clc
clear all
close all


[st_signed st_unsigned] = val_2_bin(45,8,16);
[st_signed st_unsigned] = val_2_bin(-26.56,8,16);


 [val_signed val_unsigned] = bin_2_val('000000000000000000000001',4,20);
% [val_signed val_unsigned] = bin_2_val('111111111111111111111111',4,20);
% 
% [val_signed val_unsigned] = bin_2_val('000000000000000000000001',8,16);
% [val_signed val_unsigned] = bin_2_val('111111111111111111111111',8,16);




%%%%%% X0 and Xn For the Verilog Example
[val_signed val_unsigned] = bin_2_val('000011111010010111100011',4,20);
[val_signed val_unsigned] = bin_2_val('000110100101011011100000',4,20);
%%%%% y0   For the Verilog Example
[val_signed val_unsigned] = bin_2_val('000000110100111111011111',4,20);
% 
%%%%%% Zn  For the Verilog Example
[val_signed val_unsigned] = bin_2_val('000010111111001100111110',8,16);


%%%%%% Zn  For the Verilog Example (clocked)
[val_signed val_unsigned] = bin_2_val('000010111111001001011001',8,16);
%%%%%% Xn For the Verilog Example (clocked)
[val_signed val_unsigned] = bin_2_val('000110100101011011100000',4,20);