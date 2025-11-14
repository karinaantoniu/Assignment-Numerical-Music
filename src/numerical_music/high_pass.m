function signal = high_pass(signal, fs, cutoff_freq)
  N = size(signal, 1);
  sig = fft(signal);

  % calculez vectorul de frecvente
  f = zeros(N, 1);
  pas = fs / N;
  for i = 2:N
    f(i) = f(i - 1) + pas;
     if f(i) > fs / 2
      f(i) = f(i) - fs; % Ajustez la intervalul [-fs/2, fs/2)
     endif
  endfor

  % fac masca
  mask = zeros(N, 1);
  for i= 1:N
    if abs(f(i)) > cutoff_freq % trebuie sa marchez si frecventa simetrica
      mask(i) = 1;
    endif
  endfor

  % produsul Hadmard
  new = zeros(N, 1);
  new = sig .* mask;

  % calculez inversa fourier
  newSig = ifft(new);

  % normalizez
  max_val = max(newSig);
  %for i = 1:N
  %  if abs(newSig(i)) > max_val
  %    max_val = abs(newSig(i));
  %  endif
  %endfor

   for i = 1:N
    signal(i, 1) = newSig(i) / max_val;  % normalized
  endfor

end
