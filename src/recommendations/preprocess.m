function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.

  [m, n] = size(mat); % iau dimensiunile matricii
  keepRows = ones(m, 1); % fac un vector ca sa stiu pe care vreau sa le pastrez
  keep = m;

  for i = 1:m
    cnt = 0; % verific la cate a dat rating
    for j = 1:n
      if mat(i, j) ~= 0
        cnt += 1;
      endif
    endfor
    if cnt < min_reviews
       keepRows(i) = 0; % memorez randurile bune
       keep -= 1; % si decrementez numarul de randuri
      endif
  endfor

  reduced_mat = zeros(keep, n);

	% construiesc noua matrice pe baza keepRows
  cnt = 1; % folosesc un contor pentru randuri
  for i = 1:m
    if keepRows(i) ~= 0
      reduced_mat(cnt, :) = mat(i, :); % aici le copiez rand cu rand
      cnt += 1;
    endif
  endfor

end
