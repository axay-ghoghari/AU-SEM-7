clc
clear all
close all

xmin = -16; %%%keep this as power of 2 for simplicity
xmax = 16; %%%keep this as power of 2 for simplicity
min_step = 2^-4;%%%always a power of 2 
max_step = 2^4;%%%always a power of 2
threshold = 100; %%%threshold for accumulated error

if max_step > (xmax-xmin)
   display('max_step larger than range');
   return;
end

includex = zeros(1,length([xmin:min_step:xmax]));
includey = zeros(1,length(includex));

count = 1;
includex(count) = xmin;
includey(count) = gety(includex(count));
count = count + 1;


flag=0;
while flag ==0;
    for power=log2(min_step):1:log2(max_step)
        if power==log2(min_step)
            includex(count) = includex(count-1)+ 2^power;
            includey(count) = gety(includex(count));
        else
            nextx = includex(count-1)+ 2^power;
            nexty = gety(nextx);
            sub_pointsx = includex(count-1):2^-8:nextx;
            err = zeros(1,length(sub_pointsx));
            for i = 1:1:length(sub_pointsx)
                expectedy = gety(sub_pointsx(i));
                m = ((nexty - includey(count-1))/(nextx - includex(count-1)));
                predictedy = includey(count-1) + m*(sub_pointsx(i) - includex(count-1));
                err(i) = abs(expectedy - predictedy);  
            end
            avg_error = sum(err);
            if avg_error <= threshold
                includex(count) = includex(count-1)+ 2^power;
                includey(count) = gety(includex(count));
                display([num2str(includex(count-1)) ', ' num2str(includex(count)) ', '  'Step_size 2^' num2str(power) ' ---AvgErr:' num2str(avg_error)]);
            end
        end        
    end
    if includex(count) >= xmax;
        flag=1;
        break;
    end
    count = count + 1;
end



figure(3)
plot([xmin:min_step:includex(count)],gety([xmin:min_step:includex(count)]),'r', 'LineWidth',3);
hold on;
plot(includex(1:count),includey((1:count)),'bo-', 'LineWidth',1);

grid on

length([xmin:min_step:includex(count)])

count


look_table = zeros(count-1,6);
for i=1:1:count-1
    look_table(i,:) = [includex(i+1); includex(i);  includey(i+1);  includey(i); ((includey(i+1)-includey(i))/(includex(i+1)-includex(i))); (includex(i+1)-includex(i))];
end


