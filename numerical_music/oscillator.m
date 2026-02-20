function x = oscillator(freq, fs, dur, A, D, S, R)
  % Inițializăm semnalul cu zero
  x = 0;
  % Generăm vectorul de timp
  t = transpose((0:(dur * fs - 1)) / fs);
    
  % Generăm un semnal sinusoidal
  sine_wave = sin(2 * pi * freq * t);

  % Calculăm numărul de eșantioane
  attack_samples = floor(A * fs);
  decay_samples = floor(D * fs);
  release_samples = floor(R * fs);
  sustain_samples = length(t) - attack_samples - decay_samples - release_samples;

  % Generăm envelope-ul semnalului
  attack_env = transpose(linspace(0, 1, attack_samples));
  decay_env = transpose(linspace(1, S, decay_samples));
  sustain_env = S * ones(sustain_samples, 1);
  release_env = transpose(linspace(S, 0, release_samples));
  envelope_wave = [attack_env; decay_env; sustain_env; release_env];

  % Combinația semnalului sinusoidal cu envelope-ul
  x = sine_wave .* envelope_wave;
end

