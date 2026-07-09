clear; clc; close all;

n = 1000;
iter_max = 100;

map1 = [1 0 0
        0 1 0
        0 0 1];

raw = readmatrix('fractal_newton.csv');

num_domains = size(raw,1);

for d = 1:num_domains

    a0 = raw(d,1);
    a1 = raw(d,2);
    b0 = raw(d,3);
    b1 = raw(d,4);

    A = zeros(n+1,n+1);
    B = zeros(n+1,n+1);
    C = zeros(n+1,n+1);

    for i = 0:n

        a = a0 + i*(a1-a0)/n;

        for j = 0:n

            b = b0 + j*(b1-b0)/n;

            u = [a;b];

            for i_Newton = 1:iter_max

                u_old = u;

               [F,J] = function2(u);
               if rcond(J) < 1e-14
                   break
               end
               y = J\F;

                u = u - y;

                err = max(abs(u-u_old));

                if err < 1e-6
                    break
                end
            end

            A(i+1,j+1) = u(1);
            B(i+1,j+1) = u(2);

            if sqrt((u(1)-1)^2+(u(2)-0)^2) < 0.01
                C(i+1,j+1) = 1;

            elseif sqrt((u(1)+0.5)^2+(u(2)-0.866)^2) < 0.01
                C(i+1,j+1) = 2;

            elseif sqrt((u(1)+0.5)^2+(u(2)+0.866)^2) < 0.01
                C(i+1,j+1) = 3;
            else
                C(i+1, j+1) = 0;
            end
        end
    end

    fig = figure('Visible','off');

    imagesc([a0 a1],[b0 b1],C')

    axis xy
    axis tight
    axis equal
    axis off

    colormap(map1)
    clim([0 3])

    filename = sprintf('figure%03d.png', d);

    exportgraphics(fig, filename, 'Resolution',150);

    close(fig);

    fprintf('Saved %s\n', filename);

end