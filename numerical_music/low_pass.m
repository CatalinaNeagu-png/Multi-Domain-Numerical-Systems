function signal = low_pass(signal, fs, cutoff_freq)
  % Aplicăm transformata Fourier pe semnal
  X = fft(signal);

  % Calculăm lungimea semnalului și vectorul de frecvențe corespunzător
  N = length(signal);
  f = transpose((0:N-1) * fs / N);

  % Creăm o mască pentru frecvențele sub frecvența de tăiere
  mask = f <= cutoff_freq;

  % Aplicăm filtrarea în domeniul frecvențelor
  X_filtered = X .* mask;

  % Efectuăm inversa transformatei Fourier
  signal = ifft(X_filtered);

  if max(abs(imag(signal))) < 1e-10
    signal = real(signal);
  end

  % Normalizam semnalul
  signal = signal / max(abs(signal));
end

