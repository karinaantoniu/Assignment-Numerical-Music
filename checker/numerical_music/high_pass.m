function signal = high_pass(signal, fs, cutoff_freq)
  %signal = 0;
  N = length(signal);
  sig = fft(signal);

  % calculez vectorul de frecvente
  f = zeros(1, N);
  pas = fs / N;
  for i = 1:N
    f(i) = (i - 1) * pas;
     if f(i) > fs/2
      f(i) = f(i) - fs; % Ajustez la intervalul [-fs/2, fs/2)
    endif
  endfor

  % fac masca
  mask = zeros(1, N);
  for i= 1:N
    if abs(f(i)) > cutoff_freq % trebuie sa marchez si frecventa simetrica
      mask(i) = 1;
    endif
  endfor

  % produsul Hadmard
  new = zeros(1, N);
  for i = 1:N
    new(i) = sig(i) * mask(i);
  endfor

  % calculez inversa fourier
  newSig = ifft(new);

  % normalizez
  max_val = 0;
  for i = 1:N
    if abs(newSig(i)) > max_val
      max_val = abs(newSig(i));
    endif
  endfor

   for i = 1:N
    signal(i, 1) = real(newSig(i)) / max_val;  % asigur coloană și real
  endfor

end