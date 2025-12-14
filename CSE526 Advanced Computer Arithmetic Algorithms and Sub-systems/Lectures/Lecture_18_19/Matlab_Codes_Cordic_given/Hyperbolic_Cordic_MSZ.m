clc
clear all
close all

n=20;

%initial size of all variables
z=zeros(1,n+1);
x=zeros(1,n+1);
y=zeros(1,n+1);
d=zeros(1,n+1);
Tan_Inv_Table = zeros(1,n+1);
Power_of_2_Table = zeros(1,n+1);


Power_of_2_Table_V1 = 2.^[-1:-1:-(n+1)];
%%Repeat iterations 4, 13,...
Power_of_2_Table = [Power_of_2_Table_V1([1:4]),Power_of_2_Table_V1(4),Power_of_2_Table_V1([5:13]),Power_of_2_Table_V1(13),Power_of_2_Table_V1([13:18])];
Tan_Inv_Table = atanh(Power_of_2_Table);





% %%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
% mode = 'rotation';  %%%% could  be 'vectoring' or  'rotation'
% x(1) = 1.2075; %(This is the inverse of the gain, when iterations are large, inv of gain = 0.828)
% y(1) = 0; % Set this to zero so that the y component is disabled)
% z(1) = 0.1; % Give any user desired number
% %%This example, finds the cosh and sinh values of the number in Z(1)
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% %%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
% mode = 'vectoring';  %%%% could  be 'vectoring' or  'rotation'
% x(1) = 0.4; %
% y(1) = 0.2; %
% z(1) = 0; % Set to zero
% %%%This example, finds sqrt(x^2-y^2), and tanh_inv, based on x(1) and y(1) 
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
mode = 'vectoring';  %%%% could  be 'vectoring' or  'rotation'
x(1) = 0.49+0.25; %
y(1) = 0.49-0.25; %
z(1) = 0; % Set to zero
%%%%This example, finds sqrt of 0.49 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
% mode = 'vectoring';  %%%% could  be 'vectoring' or  'rotation'
% x(1) = 0.6+1; %
% y(1) = 0.6-1; %
% z(1) = 0; % Set to zero
% %%%%This example, finds ln(0.6)
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
% mode = 'rotation';  %%%% could  be 'vectoring' or  'rotation'
% x(1) = 1.2075; %(This is the inverse of the gain, when iterations are large, inv of gain = 0.828)
% y(1) = 0; %
% z(1) = 0.4; % Set to zero
% %%%%This example, finds exp(0.4)= sinh(z)+ cosh(z)
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


for k=1:1:n
        
    if(strcmp('rotation', mode)==1)
        if(z(k) <0)
            d(k)= -1;
        else
            d(k)= 1;
        end
    elseif(strcmp('vectoring', mode)==1)
        if(y(k) <0)
            d(k)= 1;
        else
            d(k)= -1;
        end
    else
        disp('error');
        break;
    end
    
    
    x(k+1) = x(k)+y(k)*d(k)*Power_of_2_Table(k);
    y(k+1) = y(k)+x(k)*d(k)*Power_of_2_Table(k);
    z(k+1) = z(k)-d(k)*Tan_Inv_Table(k);

end



