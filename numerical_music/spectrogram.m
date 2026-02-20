function [S f t] = spectrogram(signal, fs, window_size)
    % Calculăm lungimea semnalului
    N = length(signal);
    % Calculăm numărul de ferestre complet cuprinse în semnal
    num_windows = floor(N / window_size);

    % Initializam parametrii
    S = zeros(window_size, num_windows);
    f = transpose((0:(window_size-1)))*(fs/(2*window_size));
    t = transpose((0:(num_windows-1))) * window_size / fs;

    % Parcurgem fiecare fereastră a semnalului
    for i = 1:num_windows
        window = signal((i-1)*window_size + 1 : i*window_size);
        window = window .* hanning(window_size);
        window_fft = fft(window, window_size * 2);

        % Păstrăm doar partea pozitivă a spectrului
        window_fft = window_fft(1:window_size);

        % Salvăm amplitudinile în matricea spectrogramă
        S(:,i) = abs(window_fft);
    end
end

