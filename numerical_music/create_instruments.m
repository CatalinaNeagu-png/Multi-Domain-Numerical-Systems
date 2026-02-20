function instrument_map = create_instruments(file, sample_rate, num_instruments)
  % Punem parametrii intr-un vector
  parameters = cell(num_instruments, 7); 

   % Extragem parametrii din fisier
  for i = 1 : num_instruments
    line = fgetl(file);
    parameters(i, :) = strtrim(strsplit(line, ','));
  endfor

  % Cream o mapa unde memoram numele instrumentului si oscilatorul
  instrument_map = containers.Map('KeyType', 'char', 'ValueType', 'any'); 

  % Extragem parametrii
  for i = 1 : num_instruments  
    name = char(parameters{i, 1});
    frequency = str2num(parameters{i, 2});
    duration = str2num(parameters{i, 3});
    attack_time = str2num(parameters{i, 4});
    decay_time = str2num(parameters{i, 5});
    sustain_level = str2num(parameters{i, 6});
    release_time = str2num(parameters{i, 7});

    % Formam oscilatorul cu parametrii extrasi
    oscillator_wave = oscillator(frequency, sample_rate, duration, attack_time, decay_time, sustain_level, release_time); 
    % Punem oscilatorul creat in mapa
    instrument_map(name) = oscillator_wave; 
  endfor
endfunction

