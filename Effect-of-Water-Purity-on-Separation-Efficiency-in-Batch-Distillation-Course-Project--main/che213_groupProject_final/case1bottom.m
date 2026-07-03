clear ;clc;close all;
RI_list = [1.34541; 1.34532; 1.34430; 1.34371];

a = -0.0619;
b = 0.0807;
c = 1.3396;

t = [0 10 20 30];   % put your actual time values

xp = zeros(1,4);

figure
hold on;

for i = 1:4
    RI = RI_list(i);
    
    D = b^2 - 4*a*(c - RI);
    
    if D < 0
        xp(i) = NaN;   % avoid complex
    else
        r1 = (-b + sqrt(D)) / (2*a);
        r2 = (-b - sqrt(D)) / (2*a);
        
        % choose physical root (0 to 1)
        if r1 >= 0 && r1 <= 1
            xs(i) = r1;
        else
            xs(i) = r2;
        end
    end
end

plot(t, xs, '-o')
title("Case1: Xs vs Time")
xlabel("Time (min)")
ylabel("Xs (mole fraction ethanol)")
grid on;