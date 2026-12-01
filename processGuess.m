function [game, isCorrect] = processGuess(game, guess)
% PROCESSGUESS  Check the submitted guess, count it, and save its result.

game.guessesUsed = game.guessesUsed + 1;
isCorrect = strcmpi(guess, game.targetCountry);
feedback = 'Incorrect';
if isCorrect
    feedback = 'Correct';
end
game.guessHistory{game.guessesUsed} = ...
    sprintf('%d. %s - %s', game.guessesUsed, guess, feedback);
end
