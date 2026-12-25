% Randomly picks a player like flipping a coin. Returns array of player
% names. Also plays coin flip animation.

function players = pick_player(heads_frames,tails_frames)
    name1 = input('Enter player name to pick heads: ', 's');
    name2 = input('Enter player name to pick tails: ', 's');
    coin_flip = randi(2);
    if coin_flip == 1
        players = {name1, name2};
        coin = play_animation(heads_frames, 1.5, 1.5);
    else 
        players = {name2, name1};
        coin = play_animation(tails_frames, 1.5, 1.5);
    end
    fprintf('%s is player 1! They go first.\n', players{1});
    pause(3);
    delete(coin);
end