% Displays the rules on an ASCII-art scroll, one line at a time.
% The title lettering uses the Sub-Zero font from patorjk.com.

function print_rules()
pause(.15);
disp('._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._. ');
pause(.15);
disp('|  ______   __  __     ______        ______     __  __     __         ______     ______     |');
pause(.15);
disp('| /\__  _\ /\ \_\ \   /\  ___\      /\  == \   /\ \/\ \   /\ \       /\  ___\   /\  ___\    |');
pause(.15);
disp('| \/_/\ \/ \ \  __ \  \ \  __\      \ \  __<   \ \ \_\ \  \ \ \____  \ \  __\   \ \___  \   |');
pause(.15);
disp('|    \ \_\  \ \_\ \_\  \ \_____\     \ \_\ \_\  \ \_____\  \ \_____\  \ \_____\  \/\_____\  |');
pause(.15);
disp('|     \/_/   \/_/\/_/   \/_____/      \/_/ /_/   \/_____/   \/_____/   \/_____/   \/_____/  |');
pause(.15);
disp('|_._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._._|');
pause(.15);
fprintf('\n');
pause(.15);
fprintf('\n');
disp('   ______________________________________________________')
pause(.15);
disp(' / \                                                      \.')
pause(.15);
disp('|   |     The rules of the game are simple:                |.')
pause(.15);
disp(' \_ |                                                      |.')
pause(.15);
disp('    |     Each player will input their name to pick        |.')
pause(.15);
disp('    |     a side of a coin which will then be flipped.     |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     Whoever chose the winning side is Player 1.      |.')
pause(.15);
disp('    |     The other player is Player 2.                    |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     Player 1 will go first, playing as X''s.          |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     They will begin by placing an X on one of        |.')
pause(.15);
disp('    |     the nine squares in the 3x3 board.               |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     They will choose the location of their X         |.')
pause(.15);
disp('    |     by inputting these opcodes in their              |.')
pause(.15);
disp('    |     respective locations:                            |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |                  |           |                       |.')
pause(.15);
disp('    |            1     |     4     |     7                 |.')
pause(.15);
disp('    |      ____________|___________|____________           |.')
pause(.15);
disp('    |                  |           |                       |.')
pause(.15);
disp('    |            2     |     5     |     8                 |.')
pause(.15);
disp('    |      ____________|___________|____________           |.')
pause(.15);
disp('    |                  |           |                       |.')
pause(.15);
disp('    |            3     |     6     |     9                 |.')
pause(.15);
disp('    |                  |           |                       |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     Player 2 will go next, and place an O on an      |.')
pause(.15);
disp('    |     unoccupied space on the game board.              |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     Play will alternate between players 1 and 2      |.')
pause(.15);
disp('    |     until an end state is reached.                   |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     The first player to consecutively line up 3      |.')
pause(.15);
disp('    |     of their symbol (either along a row, column,     |.')
pause(.15);
disp('    |     or diagonal) of the game board will be           |.')
pause(.15);
disp('    |     declared the winner!                             |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     If the board is filled and no one has won,       |.')
pause(.15);
disp('    |     the game has resulted in a tie, and the          |.')
pause(.15);
disp('    |     players must play again or break the tie in      |.')
pause(.15);
disp('    |     another way they see fit.                        |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |     Enjoy!                                           |.')
pause(.15);
disp('    |                                                      |.')
pause(.15);
disp('    |         — Saachi and Sebastian                       |.')
pause(.15);
disp('    |   ___________________________________________________|___')
pause(.15);
disp('    |  /                                                      /.')
pause(.15);
disp('    \_/______________________________________________________/.')
pause(.15);
fprintf('\n');

end
