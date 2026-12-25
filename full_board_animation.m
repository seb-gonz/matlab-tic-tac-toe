% Plays the full frame animation without x and y input.

function image_handle = full_board_animation(frames)
    hold on
    % Create the image once, using the first frame, centers it in the 
    % middle of the board.
    image_handle = image('XData', [0, 3], 'YData', [3, 0], ...
        'CData', frames(1).rgb, 'AlphaData', frames(1).alpha);
    
    % Starts a stopwatch to use for optimized frame timing.
    t0 = tic;           

    % Iteratively replaces last animation frame with new frame by replacing
    % image data.
    for k = 2:numel(frames)
        set(image_handle, 'CData', frames(k).rgb, 'AlphaData', frames(k).alpha);
        drawnow;
        % Waits to publish next frame until the frame's scheduled time
        % using stopwatch function for optimization and consistency.
        pause(max(0, (k-1)/24 - toc(t0)));
    end
end