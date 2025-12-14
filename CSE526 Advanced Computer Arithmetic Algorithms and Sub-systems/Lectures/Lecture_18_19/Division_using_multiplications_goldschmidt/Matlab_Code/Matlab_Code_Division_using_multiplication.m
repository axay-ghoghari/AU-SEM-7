clc
clear all
close all

n(1) = 0.3567; 
d(1) = 0.6788;
r(1) = 2-d(1);

for i=2:1:5
    n(i) = n(i-1)*r(i-1);
    d(i) = d(i-1)*r(i-1);
    r(i) = 2-d(i);
end

plot(1:1:5,n,'*b-');
hold on
plot(1:1:5,d,'>k-');
plot(1:1:5,r,'or-');
legend('N', 'D', 'R');