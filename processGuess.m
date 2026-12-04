function [game, isCorrect] = processGuess(game, guess)
% Check a guess and record its result.

% Compare the two names without checking capitalization.
isCorrect = strcmpi(guess, game.targetCountry);

% Add one to the count and use that number to pick the history spot.
guessNumber = game.guessesUsed + 1;
game.guessesUsed = guessNumber;

% Save the country name and whether it was correct in the same spot.
game.guessHistory{guessNumber} = guess;
game.guessCorrect(guessNumber) = isCorrect;
end
