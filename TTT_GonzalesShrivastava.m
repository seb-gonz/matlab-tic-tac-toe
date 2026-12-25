% Sebastian Gonzales and Saachi Shrivastava
% All coding done by Saachi and Sebastian. Matlab documentation and forums 
% were used extensively for more complicated built-in functions. Claude was
% used to explain inner-workings of functions in simpler terms and provide 
% ideas for animation optimization, though no code was directly copied from
% Claude.

clc;
clf;

% Gets filename for folder the whole project is in.
here = fileparts(mfilename('fullpath'));


% Loads frames into structure array ahead of time for optimization and
% accuracy of animation timing/framerate. * is used so that it can
% iteratively add each numbered frame.
x_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'TTT_X_Animation', 'TTT_X*.png'));
o_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'TTT_O_Animation', 'TTT_O*.png'));
heads_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'TTT_coin_flip_heads', 'coin_flip_heads*.png'));
tails_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'TTT_coin_flip_tails', 'coin_flip_tails*.png'));
TL_BR_diag_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'TL_to_BR', 'TL_to_BR*.png'));
TR_BL_diag_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'TR_to_BL', 'TR_to_BL*.png'));
L_to_R_top_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'L_to_R','Top', 'L_to_R_top*.png'));
L_to_R_middle_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'L_to_R','Middle', 'L_to_R_middle*.png'));
L_to_R_bottom_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'L_to_R','Bottom', 'L_to_R_bottom*.png'));
T_to_B_left_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'T_to_B','Left', 'T_to_B_left*.png'));
T_to_B_middle_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'T_to_B','Middle', 'T_to_B_middle*.png'));
T_to_B_right_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'T_to_B','Right', 'T_to_B_right*.png'));
P1_win_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'P1_win', 'P1_win_banner*.png'));
P2_win_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'P2_win', 'P2_win_banner*.png'));
draw_frames = load_frames(fullfile(here, 'Assets', 'Visuals', 'Win_Animations', 'draw', 'draw_banner*.png'));

%prints welcome
fprintf('Welcome to Saachi and Sebastian''s Tic-Tac-Toe game! Get ready to have fun!\n');
pause(3);


music = background_music();

% rules of the game 
print_rules();

% This gives players a chance to read the rules before proceeding
input('Press enter to proceed.','s');

% picks players 1 and 2 based on user inputted names and tells user who is
% who

% Initializes win condition to use in game loop.
game_over = false;


boardplot_GS

player_array = pick_player(heads_frames,tails_frames);

% Initializes variable to determine whose turn it is.
turn_code = 1;
% Creates empty board array.
board_array = zeros(3);


% Starts game loop.
    while game_over == false
        
        %ask player for input
        board_array = player_turn(player_array,turn_code, board_array,x_frames,o_frames);
        %add input to board

        % Check win function here. Return true/false and set game_over
        % variable to output.
        game_over = checkwin_GS(board_array, player_array,TL_BR_diag_frames,TR_BL_diag_frames,L_to_R_top_frames,L_to_R_middle_frames,L_to_R_bottom_frames,T_to_B_left_frames,T_to_B_middle_frames,T_to_B_right_frames, P1_win_frames, P2_win_frames, draw_frames);

        %switches turns
        turn_code = 3 - turn_code;
        
    end
% Ends music. Can also be used for stopping music during coding by pasting 
% into command line.
music.StopFcn = '';
stop(music);
