function submitGuess(button, ~)
% SUBMITGUESS  Update the game when the player clicks Guess.

gameData = guidata(button);
game = gameData.game;
screen = gameData.screen;
guess = getPlayerGuess(screen.guessBox);

% Ignore empty entries and clicks after the round has ended.
if isempty(guess) || ~strcmp(game.status, 'playing')
    return
end

[game, isCorrect] = processGuess(game, guess);
game.status = checkRoundStatus(isCorrect, game.guessesUsed, game.maxGuesses);

% Save the new game state and redraw the results.
gameData.game = game;
guidata(button, gameData);
set(screen.guessBox, 'String', '');
showGameScreen(game, screen);
end
