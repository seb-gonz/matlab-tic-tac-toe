% plays background music, looping until the game ends

function music = background_music()
    
    % Initializes current directory
    here = fileparts(mfilename('fullpath'));
    % Reads background music file
    [y, fs] = audioread(fullfile(here, 'Assets', 'Sounds', 'TicTacToeMusic.mp3'));
    

    % fix sideways data, sometimes happens when playing on headphones vs
    % speakers
    if size(y, 1) < size(y, 2)
        y = y.';
    end
    % mix down to mono, plays on every device
    y = mean(y, 2);

    % Adjusts music volume for sound effect volume contrast
    y = 0.4 * y;                          
    music = audioplayer(y, fs);
     % Loops the music once it ends
    music.StopFcn = @(player, ~) play(player);  
    play(music);

end
