function [F, J] = function4(x)
    a = x(1);
    b = x(2);
    F = [a^5 - 10*a^3*b^2 + 5*a*b^4 - 1;
         5*a^4*b - 10*a^2*b^3 + b^5];

    if nargout > 1
        % Jacobian
       df1da = 5*a^4 - 30*a^2*b^2 + 5*b^4;
       df1db = -20*a^3*b + 20*a*b^3;
        
       df2da = 20*a^3*b - 20*a*b^3;
       df2db = 5*a^4 - 30*a^2*b^2 + 5*b^4;
        
        J = [df1da, df1db;
             df2da, df2db];
    end
end

