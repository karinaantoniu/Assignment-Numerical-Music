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
       keepRows(i) = 0;
       keep -= 1;
      endif
  endfor

  reduced_mat = zeros(keep, n);

  cnt = 1;
  for i = 1:m
    if keepRows(i) ~= 0
      reduced_mat(cnt, :) = mat(i, :);
      cnt += 1;
    endif
  endfor

end
