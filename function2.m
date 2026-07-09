function [F, J] = function2(x)
    a = x(1);
    b = x(2);
    F = [a^3 - 3*a*b^2 - 1;
         3*a^2*b - b^3];

    if nargout > 1
        % Jacobian
        J = [3*a^2-3*b^2    -6*a*b;
             6*a*b          3*a^2-3*b^2];
    end
end

