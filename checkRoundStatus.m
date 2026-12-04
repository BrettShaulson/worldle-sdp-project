function status = checkRoundStatus(isCorrect, guessesUsed, maxGuesses)
% Set the round to win, loss, or playing after a guess.
% guessesUsed includes the guess that just came in.

% A correct guess wins, even on the last try.
if isCorrect
    status = 'win';
elseif guessesUsed >= maxGuesses
    % A wrong guess ends the round when all tries are used.
    status = 'loss';
else
    % The player can guess again while there are tries left.
    status = 'playing';
end
end
