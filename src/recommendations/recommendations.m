function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.

  mat = read_mat(path);
  Mat = preprocess(mat, min_reviews);

  [~, ~, V] = svds(Mat, num_features);

  %V = V';

  n = size(V, 1);
  similarities = zeros(n, 1);
  % iau vectorul corespunzator temei preferate
  liked_vector = V(liked_theme, :);
  liked_vector = liked_vector';

  for i = 1:n
    ThemeVector = V(i, :);
    ThemeVector = ThemeVector';
    similarities(i) = cosine_similarity(liked_vector, ThemeVector);
  endfor

  % sortez recomandarile in ordine descrescatoare
  [sim, indices] = sort(similarities, 'descend');

  recoms = []; % initializez vectorul de indici
  cnt = 0; % eu trebuie sa intorc exact num_recoms recomandari

  % parcurg indicii si verific sa nu iau in calcul tema preferata
  % apoi pun in vector exact num_recoms valori
  for i = 1:length(indices)
    if indices(i) ~= liked_theme
      recoms = [recoms; indices(i)];
      cnt = cnt + 1;
      if cnt >= num_recoms
         break;
      endif
    endif
  endfor

  recoms = recoms';

end
