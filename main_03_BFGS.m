%clc
%clear
%close all

% Warna
map1 = [0 0 0
        1 0 0
        0 1 0
        0 0 1];

options = optimoptions('fminunc', 'Display', 'iter', ...
                       'HessianApproximation', 'bfgs', 'SpecifyObjectiveGradient', true);

x = [-1.5 1.5];
x = fminunc(@function3, x, options);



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

for i = 0:n
    a = x0 + i * (x1-x0)/n
    for j = 0:n
        b = x0 + j * (x1-x0)/n;

        try
            x = fminunc(@function3, [a b], options);
            L_val = function3(x);
            
            if L_val > 1e-6  % tidak konvergen ke akar
                x = [a b];   % fallback, tandai sebagai 0
            end
        catch
            x = [999 999];   % error → pasti masuk else → C=0
        end

        A(i+1, j+1) = x(1);
        B(i+1, j+1) = x(2);

        if sqrt((x(1)-1)^2+(x(2)-0)^2) < 0.01
            C(i+1, j+1) = 1;
        elseif sqrt((x(1)+0.5)^2+(x(2)-0.866)^2) < 0.01
            C(i+1, j+1) = 2;
        elseif sqrt((x(1)+0.5)^2+(x(2)+0.866)^2) < 0.01
            C(i+1, j+1) = 3;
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
colormap(map1)
clim ([0 3])
exportgraphics(gcf, 'z3_bfgs.png', 'Resolution', 300);