function coef = spline_c2(x, y)    
    % Calculează coeficienții pentru spline cubice cu condiții de continuitate a doua derivată
    
    % Pasul 1: Interpolăm punctele de control
    n = length(x) - 1;
    h = diff(x);
    
    % Inițializăm matricea A cu zero-uri și apoi umplem banda centrală și primele/ultimele elemente pentru condițiile splinei naturale
    A = zeros(n+1);
    for i = 1:n-1
        A(i+1, i) = h(i);
        A(i+1, i+1) = 2*(h(i) + h(i+1));
        A(i+1, i+2) = h(i+1);
    end
    A(1,1) = 1;
    A(end,end) = 1;
    
    % Vectorul RHS al sistemului
    v = zeros(n+1,1);
    for i = 1:n-1
        v(i+1) = 6*((y(i+2)-y(i+1))/h(i+1) - (y(i+1)-y(i))/h(i));
    end
    
    % Rezolvăm pentru a doua derivată
    M = A\v;
    
    % Coeficienții splinei cubice
    a = y(1:end-1);
    b = diff(y)./h - h.*(2*M(1:end-1) + M(2:end))/6;
    c = M(1:end-1)/2;
    d = diff(M)./(6*h);
    
    % Combinăm corect coeficienții într-un vector coloană unic
    coef = reshape([a'; b'; c'; d'],[],1);
end
