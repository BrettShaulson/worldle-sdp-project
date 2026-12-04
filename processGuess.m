function [game, isCorrect] = processGuess(game, guess)
% Check a guess and record its result.
% isCorrect is true when the guess matches the answer.

% Compare the two names without checking capitalization.
isCorrect = strcmpi(guess, game.targetCountry);

% Find the next history spot and count the attempt.
guessNumber = game.guessesUsed + 1;
game.guessesUsed = guessNumber;

% Save the submitted name in the history.
game.guessHistory{guessNumber} = guess;
% Save its result at the same position in the results list.
game.guessCorrect(guessNumber) = isCorrect;
end
