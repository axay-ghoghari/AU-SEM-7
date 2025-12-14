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


Power_of_2_Table = 2.^[0:-1:-n];
Tan_Inv_Table = Power_of_2_Table;  %%%because this is linear cordic%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
mode = 'vectoring';  %%%% could  be 'vectoring' or  'rotation'
x(1) = 1.25; %Keep this number greater than 1.00
y(1) = 0.3; %Keep this number less than 0.5 
z(1) = 0; % 
%%This example, finds the division of value y/x
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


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
    
    
    x(k+1) = x(k)-0*y(k)*d(k)*Power_of_2_Table(k);
    y(k+1) = y(k)+x(k)*d(k)*Power_of_2_Table(k);
    z(k+1) = z(k)-d(k)*Tan_Inv_Table(k);

end



