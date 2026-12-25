% Updates visual board (not board array) including animation based on
% player input.

function update_board(coordinate_code,turn_code,x_frames, o_frames)

    x = ceil(coordinate_code/3)-.5;
    y = 3.5-(mod(coordinate_code-1,3)+1);
    % Reorients y-axis. Some images were flipped.
    set(gca, 'YDir', 'normal');

    if turn_code == 1
        play_animation(x_frames,x,y);
    else
        play_animation(o_frames,x,y);
    end

end