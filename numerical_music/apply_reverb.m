function signal = apply_reverb(signal, impulse_response)
  % Transformam raspunsul in mono
  impuls_nou = stereo_to_mono(impulse_response); 
  % Convolutie
  rez = fftconv(signal, impuls_nou); 
  % Normalizam semnalul
  signal = rez / max(abs(rez)); 
endfunction

