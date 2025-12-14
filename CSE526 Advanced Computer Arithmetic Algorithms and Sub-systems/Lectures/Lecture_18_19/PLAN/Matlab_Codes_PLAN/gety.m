function [ y ] = gety( x )

%%%choose one of the following mathematical functions

%%%%This is called sigmoid function
% % y = (1./(1+exp(-1*x)));
% % xmin = -16; %%%keep this as power of 2 for simplicity
% % xmax = 16; %%%keep this as power of 2 for simplicity
% % min_step = 2^-4;%%%always a power of 2 
% % max_step = 2^4;%%%always a power of 2
% % threshold = 5; %%%threshold for accumulated error

%%%%%%%%%%%%%%%%%%%%%%%%
y = tanh(x);
% % xmin = -16; %%%keep this as power of 2 for simplicity
% % xmax = 16; %%%keep this as power of 2 for simplicity
% % min_step = 2^-4;%%%always a power of 2 
% % max_step = 2^4;%%%always a power of 2
% % threshold = 10; %%%threshold for accumulated error


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% % y = x.^2;
% % xmin = -1; %%%keep this as power of 2 for simplicity
% % xmax = 1; %%%keep this as power of 2 for simplicity
% % min_step = 2^-6;%%%always a power of 2 
% % max_step = 2^-1;%%%always a power of 2
% % threshold = 0.5; %%%threshold for accumulated error

%%%%%%Gaussian function example%%%%%%%%
% mu = 10;
% sig = 20;
% amp = 1;
% vo = 0; 
% gaus = @(x,mu,sig,amp,vo)amp*exp(-(((x-mu).^2)/(2*sig.^2)))+vo;
% y = gaus(x,mu,sig,amp,vo);
% % xmin = -32; %%%keep this as power of 2 for simplicity
% % xmax = 52; %%%keep this as power of 2 for simplicity
% % min_step = 2^-6;%%%always a power of 2 
% % max_step = 2^4;%%%always a power of 2
% % threshold = 10; %%%threshold for accumulated error


% % y = x.^0.5;
% % xmin = 0; %%%keep this as power of 2 for simplicity
% % xmax = 1; %%%keep this as power of 2 for simplicity
% % min_step = 2^-6;%%%always a power of 2 
% % max_step = 2-1;%%%always a power of 2
% % threshold = 0.05; %%%threshold for accumulated error