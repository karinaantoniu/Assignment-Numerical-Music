function signal1 = apply_reverb(signal, impulse_response)

  monoSignal = stereo_to_mono(impulse_response);
  convSignal = fftconv(signal, monoSignal);

  % normez
  convSignal = convSignal / max(abs(convSignal));

  %disp(size(convSignal));

  % il returnez ca vector coloana
  signal1 = convSignal(:);
end