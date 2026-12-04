function game = submitGuess(game, guess)
% Submit a country name and update the round.
% guess is the name entered by the player.

% Save the guess and get its true or false result.
[game, isCorrect] = processGuess(game, guess);

% Set the status to playing, win, or loss using the new count.
game.status = checkRoundStatus(isCorrect, game.guessesUsed, game.maxGuesses);
end
