clc
clear
close all

% Warna
map1 = [1 1 1
        1 0 0
        0 1 0
        0 0 1];

iter_max = 100;

u = [-1.5; 1.5];

u_saved = u'; 

    % Newton Method Iteration
    for i = 1:iter_max
        u_old = u;
        [F, J] = function2(u);
        % menyelesaikan Jy = F
        y = J\F;
        u = u - y;
        err = max(abs(u-u_old));
        Err(i) = err;

        disp(['Iteration = ', num2str(i), ', error = ', num2str(err)]); % Display
        
        if err < 1e-6
            break
        end

        u_saved = [u_saved u'];
    end

    u_saved

%% Iterasi semua nilai awal

n = 1000;
A = zeros(n+1,n+1);
B = zeros(n+1,n+1);
C = zeros(n+1,n+1);

z3_train = zeros((n+1)^2, 7);

% z = a+ib
x0 = - 1.5;
x1 = 1.5;

p = 0;
for i = 0:n
    a = x0 + i * (x1-x0)/n;
    for j = 0:n
        p = p + 1;
        b = x0 + j * (x1-x0)/n;

        u = [a; b];
        if u(1) == 0 && u(2) == 0
            u = [1e-10; 1e-10];
        end

        u_saved = u'; 

        % Newton Method Iteration
        
        for i_Newton = 1:iter_max
            u_old = u;
            [F, J] = function2(u);
            if rcond(J) < 1e-12
                break
            end
            % menyelesaikan Jy = F
            y = J\F;
            u = u - y;
            err = max(abs(u-u_old));
            
            if err < 1e-6
                break
            end

            if i_Newton <= 2
                u_saved = [u_saved u'];
            end
        end

        A(i+1, j+1) = u(1);
        B(i+1, j+1) = u(2);

        if sqrt((u(1)-1)^2+(u(2)-0)^2) < 0.01
            C(i+1, j+1) = 1;
        elseif sqrt((u(1)+0.5)^2+(u(2)-sqrt(3)/2)^2) < 0.01
            C(i+1, j+1) = 2;
        elseif sqrt((u(1)+0.5)^2+(u(2)+sqrt(3)/2)^2) < 0.01
            C(i+1, j+1) = 3;
        else
            C(i+1, j+1) = 0;
        end

        % z3_train(p, :) = [a b C(i+1, j+1)];
        z3_train(p, :) = [u_saved C(i+1, j+1)];
    end
end

figure
imagesc([x0 x1], [x0 x1], C')
axis xy
axis tight
axis equal
%axis off
colormap(map1)
clim([0 3])

% Kalau mau save dan load data
writematrix(z3_train, 'z3_train.csv', 'Delimiter', ';');
% A = readmatrix('z3_train.csv');

return
%% coba grafik

n = 1000;
A = zeros(n+1,n+1);
B = zeros(n+1,n+1);
C = zeros(n+1,n+1);

% z = a+ib
a0 = -0.63074;
a1 = -0.63054;

b0 = -0.25786;
b1 = -0.25768;

for i = 0:n
    a = a0 + i * (a1-a0)/n;
    for j = 0:n
        b = b0 + j * (b1-b0)/n;

        u = [a; b];

        % Newton Method Iteration
        for i_Newton = 1:iter_max
            u_old = u;
            [F, J] = function2(u);
            if rcond(J) < 1e-12
                break
            end
            % menyelesaikan Jy = F
            y = J\F;
            u = u - y;
            err = max(abs(u-u_old));
            
            if err < 1e-6
                break
            end
        end

        A(i+1, j+1) = u(1);
        B(i+1, j+1) = u(2);

        if sqrt((u(1)-1)^2+(u(2)-0)^2) < 0.01
            C(i+1, j+1) = 1;
        elseif sqrt((u(1)+0.5)^2+(u(2)-sqrt(3)/2)^2) < 0.01
            C(i+1, j+1) = 2;
        elseif sqrt((u(1)+0.5)^2+(u(2)+sqrt(3)/2)^2) < 0.01
            C(i+1, j+1) = 3;
        else
            C(i+1, j+1) = 0;
        end
    end
end

figure
imagesc([a0 a1], [b0 b1], C')
axis xy
axis tight
axis equal
colormap(map1)
clim([0 3])