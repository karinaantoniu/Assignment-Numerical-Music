function mono = stereo_to_mono(stereo)
  mono = stereo;

  % stereo este un semnal cu mai multe coloane

  [m, n] = size(stereo);
  mono = zeros(m, 1); % si trebuie sa returnez un vector coloana

  % folosesc formula din text
  % pentru fiecare linie din stereo trebuie sa fac media si sa o pun in mono
  for i = 1:m
    sum = 0;
      for j = 1:n
      sum += stereo(i, j);
    endfor
    mono(i) = (1 / n) * sum;
  endfor

  % Normalize
  mono = mono / max(abs(mono));
end