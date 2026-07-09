function [L, G] = function5(x)
    a = x(1);
    b = x(2);
    F = [a^5 - 10*a^3*b^2 + 5*a*b^4 - 1;
         5*a^4*b - 10*a^2*b^3 + b^5];

    L = F(1)^2 + F(2)^2; % Sum squared error

    if nargout > 1
        % Jacobian
        J = [5*a^4 - 30*a^2*b^2 + 5*b^4,   -20*a^3*b + 20*a*b^3;
             20*a^3*b - 20*a*b^3,          5*a^4 - 30*a^2*b^2 + 5*b^4];

        % G = Gradient, turunan dari L terhadap a dan b
        G = 2*J'*F;
    end
end

