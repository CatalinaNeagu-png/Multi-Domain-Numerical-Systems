function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  % Citim matricea de la calea specificată și o preprocesăm
  mat = read_mat(path);
  mat = preprocess(mat, min_reviews);

  % Factorizăm matricea folosind SVD
  [U, S, V] = svds(mat, num_features);

  % Extragem temele din matricea V
  V_themes = transpose(V);
  vec_liked = V_themes(:, liked_theme);

  % Calculăm similaritatea între teme
  similarities = zeros(1, size(V_themes, 2));
  for i = 1:size(V_themes, 2)
    similarities(i) = cosine_similarity(V_themes(:, i), vec_liked);
  end

  % Sortăm temele în ordinea similarității și eliminăm liked_theme
  [sorted_similarities, sorted_indices] = sort(-similarities);
  sorted_indices(sorted_indices == liked_theme) = [];

  % Selectăm primele num_recoms recomandări
  recoms = sorted_indices(1:num_recoms);
end