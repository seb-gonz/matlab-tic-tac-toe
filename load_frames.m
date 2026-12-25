% Loads animation frames ahead of time, optimizing game processes and
% decreasing likelihood of frame stutters.

function frames = load_frames(pattern)

    % Creates a structure array with one entry per file in the relevant 
    % animation asset folder.
    files = dir(pattern);
    % Creates rgb and alpha data for each file ahead of time, storing them as
    % fields.
    for k = 1:numel(files)
        [rgb, ~, a] = imread(fullfile(files(k).folder, files(k).name));
        frames(k).rgb   = rgb;
        frames(k).alpha = double(a > 0);
    end
end