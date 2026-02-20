function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1
	
	% Inițializăm vectorul de rezultate
	n = length(coef);
    m = length(x_interp);
    y_interp = zeros(m, 1);

	% Calculăm valorile interpolate pentru fiecare punct
    for i = 1:m
        y_interp(i) = sum(coef .* x_interp(i).^(0:n-1)');
    end
end
