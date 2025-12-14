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
Tan_Inv_Table = atand(Power_of_2_Table);

% %%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
mode = 'rotation';  %%%% could  be 'vectoring' or  'rotation'
x(1) = 0.6075; %(This is the inverse of the gain, when iterations are large, inv of gain = 0.6073)
y(1) = 0; % Set this to zero so that the y component is disabled)
z(1) = 60; % Give any user desired angle between 0 and 90 degrees here
%%%This example, finds the cos and sin values of the angle in z(1)
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% % %%%%%%%%%%%%%%%%%%%%%%%%%Particular example of inputs
% mode = 'vectoring';  %%%% could  be 'vectoring' or  'rotation'
% x(1) = 0.9780; %
% y(1) = 0.2070; % 
% z(1) = 0; % 
% %%%This example, finds the angle
% % %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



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
    
    
    x(k+1) = x(k)-y(k)*d(k)*Power_of_2_Table(k);
    y(k+1) = y(k)+x(k)*d(k)*Power_of_2_Table(k);
    z(k+1) = z(k)-d(k)*Tan_Inv_Table(k);

end



