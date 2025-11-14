function x = oscillator(freq, fs, dur, A, D, S, R)
  x = 0; % sine column

  totalSamples = round(fs * dur);

  t = zeros(totalSamples, 1); % pentru numarul total de esantioane
  pas = 1 / fs;
  for i = 1:totalSamples
    t(i) = (i - 1) * pas;
  endfor

  x = sin(2 * pi * freq * t);

  % calculez numarul de esantioane pentru fiecare faza
  nrAttacks = floor(A * fs);
  nrDecay = floor(D * fs);
  nrRelease = floor(R * fs);
  nrSustain = totalSamples - nrAttacks - nrDecay - nrRelease;

  % calculez vectorul pentru fiecare faza
  pantaAttack = (1 - 0) / nrAttacks;
  pantaDecay = (S - 1) / nrDecay;

  % attack este un vector liniar de la 0 la 1
  attackArray = linspace(0, 1, nrAttacks)';
  % decay este un vector liniar de la 1 la sustain level (S)
  decayArray = linspace (1, S, nrDecay)';
  % sustain array este un vector constant de la o val constanta pana la sustain level
  sustainArray = S * ones(nrSustain, 1);
  % release array este un vector liniar de la sustain level la 0
  releaseArray = linspace(S, 0, nrRelease)';

  % le concatenez pe toate ca sa obtin vectorul final
  finalEnvelope = [attackArray; decayArray; sustainArray; releaseArray];

  % aplic amplitutinea pe semnal
  result = zeros(size(x));
  for i = 1:length(x)
    result(i) = x(i) * finalEnvelope(i);
  endfor

  x = result;

end
