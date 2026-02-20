function pattern = parse_pattern(file, fs, bpm, instrument_map)
  samples_per_beat = 60 * fs / bpm;
  samples_per_minibeat = samples_per_beat / 4;

  % Citim pattern-ul din fișier
  raw_pattern = fgetl(file);
  raw_pattern = strsplit(raw_pattern, ',');
  raw_pattern = strtrim(raw_pattern);
  num_minibeats = length(raw_pattern);

  % Inițializăm pattern-ul cu zero-uri
  pattern = zeros(1, samples_per_minibeat * num_minibeats);

  % Parcurgem fiecare mini-bătaie a pattern-ului
  for i = 1 : num_minibeats
    curr = (i - 1) * samples_per_minibeat + 1;
    % Dacă mini-bătaia este spațiu gol, continuăm
    if strcmp(raw_pattern{i}, '_')
      continue;
    end
    instrument = instrument_map(raw_pattern{i});

    % Calculăm indexul final pentru mini-bătaie
    e = curr + length(instrument);
    % Verificăm dacă pattern-ul are nevoie de extindere
    if length(pattern) < e
      pattern = [pattern zeros(1, e - length(pattern))];
    end
    % Actualizăm pattern-ul
    pattern(curr : e - 1) = instrument;
  end
end

