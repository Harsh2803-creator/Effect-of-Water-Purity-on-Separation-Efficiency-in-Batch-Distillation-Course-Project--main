clc;clear;close all;
RI_list = [1.36140; 1.36129; 1.36123; 1.36120];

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
            xp(i) = r2;
        else
            xp(i) = r1;
        end
    end
end

plot(t, xp, '-o')
title("Case3: Xp vs Time")
xlabel("Time (min)")
ylabel("Xp (mole fraction ethanol)")
grid on;