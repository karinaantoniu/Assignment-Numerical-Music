function mat = read_mat(path)
  # TODO: Parse the .csv file and return the matrix of values (without row and column headers).

  % citesc intai fisierul ca text
  text = fileread(path);

  % impart pe linii
  lines = strsplit(text, '\n');
  % si elimin headerul
  lines = lines(2:end);
  n = length(lines);

  mat = [];
  for i = 1:n
     % delimitez linia in functie de , si fac conversia la int
     values = str2double(strsplit(lines{i}, ','));
     mat = [mat; values(2:end)];
  end

  disp(mat);
end
