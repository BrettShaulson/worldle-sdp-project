function game = submitGuess(game, guess)
% Submit a country name and update the round.

% Check the guess and save it to the history.
[game, isCorrect] = processGuess(game, guess);

% Use the result and the new count to decide if the round is over.
game.status = checkRoundStatus(isCorrect, game.guessesUsed, game.maxGuesses);
end
