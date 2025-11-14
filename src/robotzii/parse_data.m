function [x, y] = parse_data(filename)
    % file input format:
    % n
    % x0 x1 ... xn
    % y0 y1 ... yn

    % TODO 1: Open the file for reading

    readFile = fopen(filename, 'r');

    % TODO 2: Read n, x, y from the file

    n = fscanf(readFile, '%d', 1);

    x = zeros(n, 1);
    y = zeros(n, 1);

    for i = 1:(n + 1)
      x(i) = fscanf(readFile, '%d', 1);
    endfor

    for i = 1:(n + 1)
      y(i) = fscanf(readFile, '%d', 1);
    endfor

    % TODO 3: Close the file

    fclose(readFile);

end
