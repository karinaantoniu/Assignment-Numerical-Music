function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.

  % normez intai vectorii
  normA = A / norm(A);
  normB = B / norm(B);
  % transpun vectorul coloana A ca sa pot face inmultirea
  normA = normA';

  product = normA * normB;

  secondNormA = norm(normA, 2);
  secondNormB = norm(normB, 2);

  secondProduct = secondNormA * secondNormB;

  % calculez rezultatul final
  similarity = product / secondProduct;

end
