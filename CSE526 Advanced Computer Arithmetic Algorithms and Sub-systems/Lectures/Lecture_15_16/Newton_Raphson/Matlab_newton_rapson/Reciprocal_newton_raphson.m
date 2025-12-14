clc
close all
clear all

%Assume that 0.5<=D<1, so that expected answer is always 1<(1/D)<=2
D = 0.98;
%D = 0.5;



%%Initial Guess, lets say is the following (Center of the expected answer range)
x(1)= 1.5; 

for i=1:1:20
    x(i+1) = x(i)*(2-(D*x(i)));

end

disp(['Found using NR method:  ',num2str(x(i+1), 32)]);
disp(['Expected:  ',num2str((1/D),32)]);
