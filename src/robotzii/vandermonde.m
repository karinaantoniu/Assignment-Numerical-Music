function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients

    n = length(x);
    A = zeros(n, n);

    % pentru fiecare valoare xi din vector trebuie sa ii calculez
    % puterile de la 0 la n si sa le pun in matrice pe linie

    for i=1:n
      for j = 1:n
         A(i, j) = x(i) ^ (j - 1);
       endfor
    endfor

    % trebuie acum sa calculez vectorul de coeficienti
    coef = A \ y;

endfunction
