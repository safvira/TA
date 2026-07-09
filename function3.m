function [L, G] = function3(x)
    a = x(1);
    b = x(2);
    F = [a^3 - 3*a*b^2 - 1;
         3*a^2*b - b^3];

    L = F(1)^2 + F(2)^2; % Sum squared error

    if nargout > 1
        % Jacobian
        J = [3*a^2-3*b^2    -6*a*b;
             6*a*b          3*a^2-3*b^2];

        % G = Gradient, turunan dari L terhadap a dan b
        G = 2*J'*F;
    end
end

