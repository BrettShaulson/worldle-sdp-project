function status = checkRoundStatus(isCorrect, guessesUsed, maxGuesses)
% CHECKROUNDSTATUS Decide whether the player won, lost, or can keep guessing.

% Check the answer before the guess limit. A correct last guess still wins.
if isCorrect
    status = 'win';
elseif guessesUsed >= maxGuesses
    status = 'loss';
else
    status = 'playing';
end
end
