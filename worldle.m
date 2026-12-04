function worldle
% Start and play one round of Worldle.

% Pick a country and start a fresh round.
game = startRound();

% Find the folder containing worldle.m.
gameFolder = fileparts(mfilename('fullpath'));
% Build the full path to the selected PNG.
spriteFile = fullfile(gameFolder, 'sprites', game.spriteFile);

% Each sprite is 256 pixels wide and 256 pixels tall.
spriteSize = 256;
white = [255 255 255];
% A zoom of 1 keeps the picture at its original size.
scene = simpleGameEngine(spriteFile, spriteSize, spriteSize, 1, white);

% An empty screen tells showGameScreen to create the window and its labels.
screen = showGameScreen(scene, game, []);

% Read and display one guess at a time until the round ends.
while strcmp(game.status, 'playing')
    % Wait for the player to submit a name.
    guess = getPlayerGuess(scene, screen);

    % Stop if the player pressed Escape or closed the window.
    if isempty(guess)
        break
    end

    % Save the guess and update the round status.
    game = submitGuess(game, guess);
    % Refresh the count, history, and game message.
    showGameScreen(scene, game, screen);
end
end
