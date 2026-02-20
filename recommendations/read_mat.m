function mat = read_mat(path)  
  % Citeste datele din fișier
  data = csvread(path);

  % Elimina prima linie și prima coloană
  data = data(2:end, :);
  data = data(:, 2:end);

  % Returnează matricea procesată
  mat = data;
end
