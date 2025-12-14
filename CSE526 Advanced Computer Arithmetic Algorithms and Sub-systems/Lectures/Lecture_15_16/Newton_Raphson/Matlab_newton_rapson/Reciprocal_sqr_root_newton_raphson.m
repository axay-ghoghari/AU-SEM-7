clc
close all
clear all


%Assume that 0.5<=D<1, so that expected answer is always 1<(1/D^0.5)<=1.414
D = 0.5;
%D = 0.64;

%%Assume inital value to be 1.2 (Center of the expected answer range)%%%%%%%
x(1)= 1.2;

for i=1:1:4
    x(i+1) = 0.5*x(i)*(3-(D*x(i)*x(i)));

end

disp(['Found using NR method:  ',num2str(x(i+1), 32)]);
disp(['Expected:  ',num2str((1/(D)^0.5),32)]);


