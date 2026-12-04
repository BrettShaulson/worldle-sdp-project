function worldle
% Start and play one round of Worldle.

% Pick a country and find its PNG in the sprites folder.
game = startRound();
gameFolder = fileparts(mfilename('fullpath'));
spriteFile = fullfile(gameFolder, 'sprites', game.spriteFile);

% Load the 256-by-256 image at normal size on a white background.
spriteSize = 256;
white = [255 255 255];
scene = simpleGameEngine(spriteFile, spriteSize, spriteSize, 1, white);

% An empty screen tells showGameScreen to create the window and its labels.
screen = showGameScreen(scene, game, []);

% Read and display one guess at a time until the round ends.
while strcmp(game.status, 'playing')
    guess = getPlayerGuess(scene, screen);

    % Stop if the player pressed Escape or closed the window.
    if isempty(guess)
        break
    end

    % Save the guess and show the updated count, history, and result.
    game = submitGuess(game, guess);
    showGameScreen(scene, game, screen);
end
end
