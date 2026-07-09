% Baca CSV dengan titik awal
data = readmatrix('test.csv'); % kolom 1 = a0, kolom 2 = b0
N = size(data, 1);

iter_max = 100;
results = zeros(N, 7); % [a0, b0, a1, b1, a2, b2, C]

for p = 1:N
    a0 = data(p, 1);
    b0 = data(p, 2);

    u = [a0; b0];
    if u(1) == 0 && u(2) == 0
        u = [1e-10; 1e-10];
    end
    u_saved = u'; % baris pertama = titik awal [a0, b0]

    % Newton Method Iteration
    for i_Newton = 1:iter_max
        u_old = u;
        [F, J] = function2(u);

        if rcond(J) < 1e-12
            break;
        end

        y = J \ F;
        u = u - y;
        err = max(abs(u - u_old));

        % Simpan iterasi ke-1 dan ke-2
        if i_Newton <= 2
            u_saved = [u_saved; u']; % tambah baris [a_iter, b_iter]
        end

        if err < 1e-6
            break
        end
    end

    while size(u_saved, 1) < 3
        u_saved = [u_saved; u_saved(end, :)];
    end

    % Tentukan akar konvergen (C)
    if sqrt((u(1)-1)^2 + (u(2)-0)^2) < 0.01
        C = 1;
    elseif sqrt((u(1)+0.5)^2 + (u(2)-sqrt(3)/2)^2) < 0.01
        C = 2;
    elseif sqrt((u(1)+0.5)^2 + (u(2)+sqrt(3)/2)^2) < 0.01
        C = 3;
    else
        C = 0;
    end

    % Ambil a1,b1 (iterasi 1) dan a2,b2 (iterasi 2)
    % u_saved baris 1 = [a0,b0], baris 2 = [a1,b1], baris 3 = [a2,b2]
    a1 = u_saved(2, 1); b1 = u_saved(2, 2);
    a2 = u_saved(3, 1); b2 = u_saved(3, 2);

    results(p, :) = [a0, b0, a1, b1, a2, b2, C];
end

% Tampilkan dan simpan
writematrix(results, 'z3_test.csv', 'Delimiter', ';');