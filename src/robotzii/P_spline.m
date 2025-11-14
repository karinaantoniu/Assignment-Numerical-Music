function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients

  y = zeros(size(x_interp));
  n = length(x_interp);
  nIntervals = length(x) - 1;

  for i = 1:n
    xi = x_interp(i);
    % acum trebuie sa vad pe ramura ma incadrez, asa ca
    % trebuie sa gasesc intervalul

    interval = 1;
    while interval < nIntervals && xi >= x(interval + 1)
      interval = interval + 1;
    endwhile

    % trebuie sa iau coeficientii din coef corespunzatori intervalului

     a = coef(4 * (interval - 1) + 1);
     b = coef(4 * (interval - 1) + 2);
     c = coef(4 * (interval - 1) + 3);
     d = coef(4 * (interval - 1) + 4);

     % acum ca am toate informatiile trebuie sa calculez Pspine
     % din formula si(x) = ai + bi(x-xi) + ci(x-xi)^2 + di(x-xi)^3

    variabila = xi - x(interval);
    y_interp(i) = a + b * variabila + c * variabila ^ 2 + d * variabila ^ 3;

  endfor
end
