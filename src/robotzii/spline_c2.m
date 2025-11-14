function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

  n = length(x) - 1;
  N = 4 * n; % avem 4n coeficienti de aflat

  A = sparse(N, N);
  b = zeros(N, 1);

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)

	% TOOD 1: si(xi) = yi, i = 0 : n - 1

  count = 1;
  for i = 1:n
    xi = x(i);
    A(count, 4 * (i - 1) + 1) = 1; % a_i term
    b(count) = y(i);
    count = count + 1;
  endfor

	% TODO 2: s_n-1(xn) = yn

  xn = x(n + 1);
  h = xn - x(n);
  A(count, 4 * (n - 1) + 1) = 1; % a_n-1
  A(count, 4 * (n - 1) + 2) = h; % b_n-1
  A(count, 4 * (n - 1) + 3) = h ^ 2; % c_n-1
  A(count, 4 * (n - 1) + 4) = h ^ 3; % d_n-1
  b(count) = y(n + 1);
  count = count + 1;

  for i = 1:n-1
    xi_plus1 = x(i + 1);
    hi = xi_plus1 - x(i);

    % TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1

    A(count, 4 * (i - 1) + 1) = 1; % a_i
    A(count, 4 * (i - 1) + 2) = hi; % b_i
    A(count, 4 * (i - 1) + 3) = hi ^ 2; % c_i
    A(count, 4 * (i - 1) + 4) = hi ^ 3; % d_i
    A(count, 4 * i + 1) = -1; % -a_{i+1}
    b(count) = 0;
    count = count + 1;

	  % TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1

     A(count, 4 * (i - 1) + 2) = 1; % b_i
     A(count, 4 * (i - 1) + 3) = 2 * hi; % c_i
     A(count, 4 * (i - 1) + 4) = 3 * hi ^ 2; % d_i
     A(count, 4 * i + 2) = -1; % -b_{i+1}
     b(count) = 0;
     count = count + 1;

	  % TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1

    A(count, 4 * (i - 1) + 3) = 2; % c_i
    A(count, 4 * (i - 1) + 4) = 6 * hi; % d_i
    A(count, 4 * i + 3) = -2; % -c_{i+1}
    b(count) = 0;
    count = count + 1;

  endfor

	  % TODO 6: s0''(x0) = 0
    A(count, 3) = 2; % c_0
    b(count) = 0;
    count = count + 1;

	  % TODO 7: s_n-1''(x_n) = 0

    A(count, 4 * (n - 1) + 3) = 2; % c_{n-1}
    A(count, 4 * (n - 1) + 4) = 6 * (x(n + 1) - x(n)); % d_{n-1}
    b(count) = 0;

	  % Solve the system of equations

    coef = A \ b;


end
