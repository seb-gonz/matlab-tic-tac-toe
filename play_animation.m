% Plays the player token animation in the correct position by taking in x and y values
% from main function and container functions.

function image_handle = play_animation(frames, x, y)
    hold on
    % Create the image once, using the first frame, centers it in proper
    % square.
    image_handle = image('XData', [x-0.5, x+0.5], 'YData', [y+0.5, y-0.5], ...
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