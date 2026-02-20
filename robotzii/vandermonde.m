function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % Calculăm lungimea vectorului de intrare
    n = length(x);
    
    % Inițializăm matricea Vandermonde cu zero-uri
    A = zeros(n);
    
    % Construim matricea Vandermonde
    for i = 1:n
        A(:, i) = x.^(i-1);
    end
    
    % Rezolvăm sistemul liniar pentru a obține coeficienții
    coef = A\y;
end
