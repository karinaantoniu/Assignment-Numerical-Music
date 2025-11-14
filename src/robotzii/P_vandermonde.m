function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1

	% TODO: Calcualte y_interp using the Vandermonde coefficients

  n = length(x_interp);
  m = length(coef);
  y_interp = zeros(size(x_interp));

  for i = 1:n % iterez prin vectorul de solutii pentru care trebuie sa calculez
    sum = 0;
    for j = 1:m % iterez prin coeficienti
      sum += x_interp(i) ^ (j - 1) * coef(j);
    endfor
    y_interp(i) = sum;
  endfor
end
