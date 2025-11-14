function [S f t] = spectrogram(signal, fs, window_size)
  sSize = length(signal);
  nrWindows = floor(sSize / window_size);

  S = zeros(window_size, nrWindows);
  f = zeros(window_size, 1);
  t = zeros(nrWindows, 1);

  for i = 1:nrWindows
    % fereastra incepe de la pozitia i si se termina la pozitia i + 1
    % si are dimensiunea window_size
    windowStart = (i - 1) * window_size + 1;
    windowStop = i * window_size;

    % iau portiunea din semnal cuprinsa intre cei doi indici
    semnal = signal(windowStart : windowStop);

    % hanning netezeste marginile portiunii de semnal taiate
    % pentru a face spectograma mai realista
    win = hanning(window_size); % este vector

    % aplic hanning pe portiunea de semnal
    for k = 1:window_size
      semnal(k) = semnal(k) * win(k);
    end

    FourierComplex = fft(semnal, 2 * window_size);

    % acum trebuie sa inlatur partile conjugate, deci ma intereseaza
    % doar prima jumatate
    S(:, i) = abs(FourierComplex(1:window_size)); % il salvez pe o alta coloana

  endfor

  % matricea S este un grafic ce are pe linii frecventa si pe coloane timpul

  % frequency vector
  % trebuie sa parcurg fiecare rand din S
  nr_totalFrecvente = 2 * window_size;
  pasFreq = fs / nr_totalFrecvente;

  for i = 1:window_size
    f(i) = (i - 1) * pasFreq;
  endfor

  % time vector
  % trebuie sa parcurg fiecare coloana din S
  pas = window_size / fs;

  for i = 1:nrWindows
    t(i) = (i - 1) * pas;
  endfor

end
