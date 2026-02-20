function mono = stereo_to_mono(stereo)
  % Convertim semnalul in mono
  mono = mean(stereo, 2); 
  % Normalizam
  mono = mono / max(abs(mono));
endfunction

