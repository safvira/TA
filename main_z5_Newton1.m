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

iter_max = 100;


u = [-1.5; 1.5];

u_saved = u'; 

    % Newton Method Iteration
    for i = 1:iter_max
        u_old = u;
        [F, J] = function4(u);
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

z5_train = zeros((n+1)^2, 7);

% z = a+ib
x0 = - 1.5;
x1 = 1.5;
p = 0;

%akar z^5=1
r2_x = cos(2*pi/5);  r2_y = sin(2*pi/5);
r3_x = cos(4*pi/5);  r3_y = sin(4*pi/5);
r4_x = cos(6*pi/5);  r4_y = sin(6*pi/5);
r5_x = cos(8*pi/5);  r5_y = sin(8*pi/5);

for i = 0:n
    a = x0 + i * (x1-x0)/n;
    for j = 0:n
        p = p + 1;
        b = x0 + j * (x1-x0)/n;

        u = [a; b];
        if u(1) == 0 && u(2) == 0
            u = [1e-3; 1e-3];
        end

        u_saved = u'; 

        % Newton Method Iteration
        for i_Newton = 1:iter_max
            u_old = u;
            [F, J] = function4(u);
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
                u_saved = [u_saved, u'];
            end
        end

        while length(u_saved) < 6
            u_saved = [u_saved, u_saved(end-1:end)];
        end

        A(i+1, j+1) = u(1);
        B(i+1, j+1) = u(2);

        if isnan(u(1)) || isnan(u(2)) || isinf(u(1)) || isinf(u(2))
            C(i+1, j+1) = 0;
        % PENENTUAN AKAR BERDASARKAN JARAK PRESISI
        elseif sqrt((u(1)-1)^2 + (u(2)-0)^2) < 0.05
            C(i+1, j+1) = 1;
        elseif sqrt((u(1)-r2_x)^2 + (u(2)-r2_y)^2) < 0.05
            C(i+1, j+1) = 2;
        elseif sqrt((u(1)-r3_x)^2 + (u(2)-r3_y)^2) < 0.05
            C(i+1, j+1) = 3;
        elseif sqrt((u(1)-r4_x)^2 + (u(2)-r4_y)^2) < 0.05
            C(i+1, j+1) = 4;
        elseif sqrt((u(1)-r5_x)^2 + (u(2)-r5_y)^2) < 0.05
            C(i+1, j+1) = 5;
        else
            C(i+1, j+1) = 0;
        end

        % z5_train(p, :) = [a b C(i+1, j+1)];
        z5_train(p, :) = [u_saved C(i+1, j+1)];
    end
end

fig = figure;
imagesc([x0 x1], [x0 x1], C')
axis xy
axis tight
axis equal
%axis off
colormap(map2)
clim([0 5])


% Misalkan mau masuk ke metode klasifikasi

%X = z5_train(:, 1:2);
%Y = z5_train(:, 3);

% Kalau mau save dan load data
%writematrix(z5_train, 'z5_train1.csv', 'Delimiter', ';');
% A = readmatrix('z5_train.csv');
return
%% coba grafik
%%clc
%%clear
%%close all
% Warna
map2 = [1 1 1   % putih
        1 0 0   % merah
        1 1 0   % kuning lime
        0 1 0   % hijau neon
        0 1 1   % biru terang
        0 0 1]; % ungu/magenta
iter_max = 100;

u = [-1; -1];
u_saved = u';
% Newton Method Iteration
for i = 1:iter_max
    u_old = u;
    [F, J] = function4(u);
    y = J\F;
    u = u - y;
    err = max(abs(u-u_old));
    Err(i) = err;
    disp(['Iteration = ', num2str(i), ', error = ', num2str(err)]);
    if err < 1e-6
        break
    end
    if i <= 3
        u_saved = [u_saved u'];
    end
end
u_saved

% Iterasi semua nilai awal
n = 500;
A = zeros(n+1,n+1);
B = zeros(n+1,n+1);
C = zeros(n+1,n+1);
z5_train = zeros((n+1)^2, 7);

% ── DOMAIN ──────────────────────────────
a0 = 0.477785;  a1 = 0.477815;   % batas sumbu X
b0 = 0.656505;  b1 = 0.656535;   % batas sumbu Y
% ────────────────────────────────────────

% akar z^5=1
r2_x = cos(2*pi/5);  r2_y = sin(2*pi/5);
r3_x = cos(4*pi/5);  r3_y = sin(4*pi/5);
r4_x = cos(6*pi/5);  r4_y = sin(6*pi/5);
r5_x = cos(8*pi/5);  r5_y = sin(8*pi/5);

p = 0;
for i = 0:n
    a = a0 + i * (a1-a0)/n   % ← pakai a0, a1
    for j = 0:n
        p = p + 1;
        b = b0 + j * (b1-b0)/n;   % ← pakai b0, b1
        u = [a; b];
        if u(1) == 0 && u(2) == 0
            u = [1e-10; 1e-10];
        end
        u_saved = u';

        % Newton Method Iteration
        for i_Newton = 1:iter_max
            u_old = u;
            [F, J] = function4(u);
            if rcond(J) < 1e-12
                break
            end
            y = J\F;
            u = u - y;
            err = max(abs(u-u_old));
            if err < 1e-6
                break
            end
            if i_Newton <= 2
                u_saved = [u_saved, u'];
            end
        end

        while length(u_saved) < 6
            u_saved = [u_saved, u_saved(end-1:end)];
        end

        A(i+1, j+1) = u(1);
        B(i+1, j+1) = u(2);

        if isnan(u(1)) || isnan(u(2)) || isinf(u(1)) || isinf(u(2))
            C(i+1, j+1) = 0;
        elseif sqrt((u(1)-1)^2    + (u(2)-0)^2)    < 0.01,  C(i+1,j+1) = 1;
        elseif sqrt((u(1)-r2_x)^2 + (u(2)-r2_y)^2) < 0.01,  C(i+1,j+1) = 2;
        elseif sqrt((u(1)-r3_x)^2 + (u(2)-r3_y)^2) < 0.01,  C(i+1,j+1) = 3;
        elseif sqrt((u(1)-r4_x)^2 + (u(2)-r4_y)^2) < 0.01,  C(i+1,j+1) = 4;
        elseif sqrt((u(1)-r5_x)^2 + (u(2)-r5_y)^2) < 0.01,  C(i+1,j+1) = 5;
        else,  C(i+1, j+1) = 0;
        end

        z5_train(p, :) = [u_saved C(i+1, j+1)];
    end
end

fig = figure;
imagesc([a0 a1], [b0 b1], C')   % ← pakai a0,a1,b0,b1
axis xy
axis image
axis equal
colormap(map2)
clim([0 5])
