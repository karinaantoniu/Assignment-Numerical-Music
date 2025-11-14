function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.

  normA = A / norm(A);
  normB = B / norm(B);
  normA = normA';

  product = normA * normB;

  %A = A';

  %product = A * B;

  secondNormA = norm(normA, 2);
  secondNormB = norm(normB, 2);

  secondProduct = secondNormA * secondNormB;

  similarity = product / secondProduct;

end