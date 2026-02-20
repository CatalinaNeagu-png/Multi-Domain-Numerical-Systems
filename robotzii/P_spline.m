function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients


	% Numărul de intervale spline
	n = length(x) - 1;
    y_interp = zeros(length(x_interp), 1);
    
	% Iterăm prin punctele de interpolare
    for i = 1:length(x_interp)
		% Găsim intervalul spline corespunzător punctului de interpolare
        for j = 1:n
            if x_interp(i) >= x(j) && x_interp(i) <= x(j+1)
				% Extragem coeficienții splinei pentru intervalul găsit
                a = coef((j-1)*4 + 1);
                b = coef((j-1)*4 + 2);
                c = coef((j-1)*4 + 3);
                d = coef((j-1)*4 + 4);
                
				% Calculăm valoarea interpolată pentru punctul curent
                y_interp(i) = a + b*(x_interp(i) - x(j)) + c*(x_interp(i) - x(j))^2 + d*(x_interp(i) - x(j))^3;
                break;
            end
        end
    end
end
