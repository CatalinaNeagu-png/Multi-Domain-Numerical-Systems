function similarity = cosine_similarity(A, B)
  % Calculează similaritatea cosinus între doi vectori
  % A, B - vectorii de intrare

  % Calculează produsul scalar între cei doi vectori
  dot_product = dot(A, B);

  % Calculează normele
  norm_A = norm(A);
  norm_B = norm(B);

  % Calculează similaritatea cosinus
  similarity = dot_product / (norm_A * norm_B);
end