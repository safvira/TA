clc
clear
close all

% Warna
map2 = [1 1 1   % putih
        1 0 0   % merah
        1 1 0   % kuning lime
        0 1 0   % hijau neon
        0 1 1   % biru terang
        0 0 1]; % ungu/magenta

options = optimoptions('fminunc', 'Display', 'iter', ...
                       'HessianApproximation', 'bfgs', 'SpecifyObjectiveGradient', true);

x = [-1.5 1.5];
x = fminunc(@function5, x, options);

disp(x)

%% Iterasi semua nilai awal

% options = optimoptions('fsolve', 'Algorithm', 'levenberg-marquardt', ...
%                        'Display', 'off', 'SpecifyObjectiveGradient', true)

options = optimoptions('fminunc', 'Display', 'off', ...
                       'HessianApproximation', 'bfgs', 'SpecifyObjectiveGradient', true);

n = 1000;
A = zeros(n+1,n+1);
B = zeros(n+1,n+1);
C = zeros(n+1,n+1);

% z = a+ib
x0 = - 1.5;
x1 = 1.5;

% akar z^5=1
r2_x = cos(2*pi/5);  r2_y = sin(2*pi/5);
r3_x = cos(4*pi/5);  r3_y = sin(4*pi/5);
r4_x = cos(6*pi/5);  r4_y = sin(6*pi/5);
r5_x = cos(8*pi/5);  r5_y = sin(8*pi/5);

for i = 0:n
    a = x0 + i * (x1-x0)/n;
    for j = 0:n
        b = x0 + j * (x1-x0)/n;

        try
            x = fminunc(@function5, [a b], options);
            L_val = function5(x);
            
            if L_val > 1e-6  % tidak konvergen ke akar
                x = [a b];   % fallback, tandai sebagai 0
            end
        catch
            x = [999 999];   % error → pasti masuk else → C=0
        end

        A(i+1, j+1) = x(1);
        B(i+1, j+1) = x(2);

        if sqrt((x(1)-1)^2 + (x(2)-0)^2) < 0.05
            C(i+1, j+1) = 1;
        elseif sqrt((x(1)-r2_x)^2 + (x(2)-r2_y)^2) < 0.05
            C(i+1, j+1) = 2;
        elseif sqrt((x(1)-r3_x)^2 + (x(2)-r3_y)^2) < 0.05
            C(i+1, j+1) = 3;
        elseif sqrt((x(1)-r4_x)^2 + (x(2)-r4_y)^2) < 0.05
            C(i+1, j+1) = 4;
        elseif sqrt((x(1)-r5_x)^2 + (x(2)-r5_y)^2) < 0.05
            C(i+1, j+1) = 5;
        else
            C(i+1, j+1) = 0;
            
        end
    end
end

figure
imagesc([x0 x1], [x0 x1], C')
axis xy
axis tight
axis equal
axis off
colormap(map2)
clim([0 5])

exportgraphics(gcf,'z5_bfgs.png','Resolution',300)