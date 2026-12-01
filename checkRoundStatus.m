function status = checkRoundStatus(isCorrect, guessesUsed, maxGuesses)
% CHECKROUNDSTATUS  Decide whether the player won, lost, or can keep going.

% Check for a win first because the sixth guess can still be correct.
if isCorrect
    status = 'win';
elseif guessesUsed >= maxGuesses
    status = 'loss';
else
    status = 'playing';
end
end
