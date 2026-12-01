function guess = getPlayerGuess(guessBox)
% GETPLAYERGUESS  Read what the player typed and trim extra spaces.
guess = strtrim(get(guessBox, 'String'));
end
