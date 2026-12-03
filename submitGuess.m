function game = submitGuess(game, guess)
% SUBMITGUESS Apply one complete, nonblank guess to the current round.
% First count and save the attempt, then use the new count to check if the
% round should continue. Keeping this separate lets us test without a GUI.

[game, isCorrect] = processGuess(game, guess);
game.status = checkRoundStatus(isCorrect, game.guessesUsed, game.maxGuesses);
end
