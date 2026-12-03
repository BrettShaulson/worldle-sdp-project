function [game, isCorrect] = processGuess(game, guess)
% PROCESSGUESS Check the country name and save the result in the history.

% strcmpi compares the names without caring whether the letters are capital.
isCorrect = strcmpi(guess, game.targetCountry);

% The new attempt count is also the index of the next history spot.
game.guessesUsed = game.guessesUsed + 1;
game.guessHistory{game.guessesUsed} = guess;
game.guessCorrect(game.guessesUsed) = isCorrect;
end
