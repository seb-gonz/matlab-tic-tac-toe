# Tic-Tac-Toe in MATLAB

A two-player tic-tac-toe game for MATLAB, with animated pixel-art pieces and its own background music.

![A sample game: the coin flip, five moves and a diagonal win](media/sample-game.gif)

*A sample game, rebuilt from the game's animation frames.*

## Running it

1. Download or clone this repository.
2. Open the folder in MATLAB and run `TTT_GonzalesShrivastava.m`.

No toolboxes are needed. The game finds its images and music relative to its own folder, so it runs from wherever you put it. Turn your sound on to hear the music.

## Playing

You type in the Command Window, and the board appears in a figure window.

1. Each player types a name, one for heads and one for tails. A coin flip decides who is Player 1.
2. Player 1 plays X and goes first. On your turn, type the number of an empty square:

   ```
    1 | 4 | 7
   ---+---+---
    2 | 5 | 8
   ---+---+---
    3 | 6 | 9
   ```

3. Three in a row, column or diagonal wins. If the board fills up first, it's a draw.

## How it works

- **Board.** The board is a 3×3 matrix: 0 for empty, 1 for X, 2 for O. The squares are numbered down the columns because that is how MATLAB numbers the elements of a matrix (linear indexing), so the number a player types is used directly as the index.
- **Input.** A move must be a whole number from 1 to 9 and an empty square. Anything else gets a message and another try.
- **Winning.** After each move, `checkwin_GS` checks the three rows, three columns and two diagonals for both players, then checks for a full board. Each of the eight possible lines has its own animation.
- **Animation.** Every frame is loaded into memory once at the start (`load_frames`). `play_animation` creates one image and swaps in each new frame's pixels, waiting for that frame's scheduled time (`tic`/`toc`) so the animations run at a steady 24 frames per second.
- **Music.** `background_music` reads the MP3, mixes it to mono and loops it until the game ends.

## Files

| File | Purpose |
| --- | --- |
| `TTT_GonzalesShrivastava.m` | Main script: loads the assets, shows the rules, runs the game loop |
| `print_rules.m` | Prints the rules on an ASCII-art scroll |
| `pick_player.m` | Takes the players' names and flips the coin |
| `boardplot_GS.m` | Draws the empty board |
| `player_turn.m` | Asks for a move and checks it |
| `check_taken_GS.m` | Checks whether a square is taken |
| `update_board.m` | Plays the X or O animation in the chosen square |
| `checkwin_GS.m` | Checks for a win or a draw and plays the ending animations |
| `load_frames.m` | Loads an animation's frames ahead of time |
| `play_animation.m` | Plays an animation in one square |
| `full_board_animation.m` | Plays an animation over the whole board |
| `background_music.m` | Loops the soundtrack |
| `Assets/` | Animation frames (PNG) and the soundtrack (MP3) |

## Credits

- Code: Saachi Shrivastava and Sebastian Gonzales
- Art, animations and music: Sebastian Gonzales
- The rules title uses the Sub-Zero font from patorjk.com.

Made for Cornerstone of Engineering at Northeastern University, fall 2026.
