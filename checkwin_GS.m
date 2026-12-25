% Checks the board array after a move, comparing current state to known
% win states. Returns true if the game is over (a win or a draw) and false
% if it should keep going. Plays relevant animations if an end state is
% reached.
function game_over = checkwin_GS(board,player_array,TL_BR_frames, TR_BL_frames, L_to_R_top_frames, L_to_R_middle_frames, L_to_R_bottom_frames, T_to_B_left_frames, T_to_B_middle_frames, T_to_B_right_frames, P1_win_frames, P2_win_frames, draw_frames)
    b = board;
    
    % X Row Checks
    if (b(1,1)==1 && b(1,2)==1 && b(1,3)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_top_frames);
        full_board_animation(P1_win_frames);
    
    elseif (b(2,1)==1 && b(2,2)==1 && b(2,3)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_middle_frames);
        full_board_animation(P1_win_frames);
    
    elseif (b(3,1)==1 && b(3,2)==1 && b(3,3)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_bottom_frames);
        full_board_animation(P1_win_frames);
    
    
    % X Column Checks
    elseif (b(1,1)==1 && b(2,1)==1 && b(3,1)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_left_frames);
        full_board_animation(P1_win_frames);

    elseif (b(1,2)==1 && b(2,2)==1 && b(3,2)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_middle_frames);
        full_board_animation(P1_win_frames);
    
    elseif (b(1,3)==1 && b(2,3)==1 && b(3,3)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_right_frames);
        full_board_animation(P1_win_frames);
    
    % X Diagonal Checks
    elseif (b(1,1)==1 && b(2,2)==1 && b(3,3)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(TL_BR_frames);
        full_board_animation(P1_win_frames);
        
    
    elseif (b(1,3)==1 && b(2,2)==1 && b(3,1)==1)
        fprintf('%s wins!\n', player_array{1});
        game_over = true;
        pause(.7);
        full_board_animation(TR_BL_frames);
        full_board_animation(P1_win_frames);
    
    
    % O Row Checks
    elseif b(1,1)==2 && b(1,2)==2 && b(1,3)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_top_frames);
        full_board_animation(P2_win_frames);
    
    elseif b(2,1)==2 && b(2,2)==2 && b(2,3)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_middle_frames);
        full_board_animation(P2_win_frames);
    
    elseif b(3,1)==2 && b(3,2)==2 && b(3,3)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(L_to_R_bottom_frames);
        full_board_animation(P2_win_frames);
    
    
    % O Column Checks
    elseif b(1,1)==2 && b(2,1)==2 && b(3,1)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_left_frames);
        full_board_animation(P2_win_frames);
    
    elseif b(1,2)==2 && b(2,2)==2 && b(3,2)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_middle_frames);
        full_board_animation(P2_win_frames);
    
    elseif b(1,3)==2 && b(2,3)==2 && b(3,3)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(T_to_B_right_frames);
        full_board_animation(P2_win_frames);
    
    % O Diagonal Check
    elseif b(1,1)==2 && b(2,2)==2 && b(3,3)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(TL_BR_frames);
        full_board_animation(P2_win_frames);
    
    elseif b(1,3)==2 && b(2,2)==2 && b(3,1)==2
        fprintf('%s wins!\n', player_array{2});
        game_over = true;
        pause(.7);
        full_board_animation(TR_BL_frames);
        full_board_animation(P2_win_frames);
    
    
    % board full, no winner, so it's a draw
    elseif all(b(:) ~= 0)
        game_over = true;
        disp("Draw!")
        full_board_animation(draw_frames);
    else
        game_over = false;
    
    end


end