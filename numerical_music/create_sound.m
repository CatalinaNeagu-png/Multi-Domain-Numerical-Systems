function [signal fs] = create_sound(filename)
  % Extragem datele din fisier si le atribuim variabilelor corespunzatoare
  file = fopen(filename, 'r');
  variables = fgetl(file);
  variables = strtrim(strsplit(variables, ','));
  
  beats_per_min = str2num(variables{1});
  fs = str2num(variables{2});
  num_instruments = str2num(variables{3});

  instrument_map = create_instruments(file, fs, num_instruments); % Cream o mapa cu datele extrase

  % Formam pattern ul sunetului
  pattern1 = parse_pattern(file, fs, beats_per_min, instrument_map);
  pattern2 = parse_pattern(file, fs, beats_per_min, instrument_map);

  fclose(file);

  % Aducem pattern urile la aceeasi dimensiune
  if length(pattern1) > length(pattern2)
    pattern2 = [pattern2 zeros(1, length(pattern1) - length(pattern2))];
  else
    pattern1 = [pattern1 zeros(1, length(pattern2) - length(pattern1))];
  end

  % Formam semnalul si il normalizam
  signal = pattern1 + pattern2;
  signal = signal(:);
  signal = signal / max(abs(signal));
endfunction



