function worldle
% WORLDLE Play one round of the country guessing game in MATLAB.
% Open this folder in MATLAB and run worldle to start a new round.

% Start a round so we know which of the three downloaded PNGs to open.
game = startRound();
gameFolder = fileparts(mfilename('fullpath'));
spriteFile = fullfile(gameFolder, 'sprites', game.spriteFile);

% Each PNG is a one-sprite sheet at its original 256-by-256 size.
% Keep it at normal size and show the black shape on white.
scene = simpleGameEngine(spriteFile, 256, 256, 1, [255 255 255]);
screen = showGameScreen(scene, game, []);

% Read a guess, update the game data, and redraw the board. The loop ends
% as soon as the player guesses correctly or runs out of attempts.
while strcmp(game.status, 'playing')
    guess = getPlayerGuess(scene, screen);

    % An empty result means the player pressed Escape or closed the window.
    if isempty(guess)
        return
    end

    game = submitGuess(game, guess);
    showGameScreen(scene, game, screen);
end
% The final board stays visible so the player can read the result.
end
