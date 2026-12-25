% Handles all player turn mechanics, including turn notification, placement
% coordinate input, and utilization of check taken function.
% Returns board array, then icon updates are handled in another function

function new_board_array = player_turn(player_array,turn_code,board_array,x_frames,o_frames)

    symbol_array = ['X','O'];
    code_valid = false;

    % Makes a copy of the board array to non-destructively update it
    new_board_array = board_array;

    % Tells players whose turn it is.
    fprintf('%s, it is your turn!\n', player_array{turn_code});

    % Repeats code until player uses a valid input code to choose a
    % location on the board that is unoccupied
    while(code_valid == false)
        
       % Gets player code through user input
       input_code = input('Please enter a coordinate code to place your symbol: ', 's');
       double_code = str2double(input_code);
      
       % checks if code corresponds to a valid position on the board
       if ((mod(double_code,1) == 0) && (1<=double_code)&&(double_code<=9))
           % Checks if space is occupied. If free, updates board array with
           % selection and notifies them of their choice. Tells user if
           % occupied.
           if (check_taken_GS(board_array,double_code)==false)
                   new_board_array(double_code) = turn_code;
                   update_board(double_code,turn_code,x_frames,o_frames);
                   fprintf('You have placed an %s at position %i.\n', symbol_array(turn_code), double_code);
                   code_valid = true;
           end
       else
            disp('Input code invalid. Please choose a whole number from 1 to 9.');
       
       end
    
    end
end