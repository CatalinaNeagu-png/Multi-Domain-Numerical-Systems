function reduced_mat = preprocess(mat, min_reviews)
  % Preprocesează o matrice de date eliminând rândurile cu un număr minim de recenzii 
  % Numără recenziile nenule pentru fiecare rând
  num_reviews = sum(mat ~= 0, 2);

  % Identifică rândurile care au suficiente recenzii
  valid_rows = num_reviews >= min_reviews;

  % Selectează doar rândurile valide din matrice
  reduced_mat = mat(valid_rows, :);
end