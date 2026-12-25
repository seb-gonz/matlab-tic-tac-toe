% Checks if a board space is unoccupied using a matrix to represent
% a simplified board.

function taken = check_taken_GS(board_array,coordinate_code)
    if (board_array(coordinate_code) == 0)
        taken = false;
    else
        disp('Sorry, but that space is occupied. Try again.');
        taken = true;
    end
end