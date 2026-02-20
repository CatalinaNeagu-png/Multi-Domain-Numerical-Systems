function [x, y] = parse_data(filename)
    % file input format:
    % n
    % x0 x1 ... xn
    % y0 y1 ... yn

    % Deschidem fisierul pentru a-l citi
    fid = fopen(filename, 'r');

    % Citim valorile din fisier
    n = fscanf(fid, '%d', 1);
    x = fscanf(fid, '%f', n+1);
    y = fscanf(fid, '%f', n+1);

    % Inchidem fisierul
    fclose(fid);
end