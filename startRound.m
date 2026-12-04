function game = startRound()
% Pick a country and reset the guess count and history.

% Each row pairs a country name with its picture file.
countries = {'Australia', 'au.png';
             'Italy',     'it.png';
             'Brazil',    'br.png'};

% Pick a random number from 1 to the number of rows.
row = randi(size(countries, 1));
% Column 1 holds the answer. Column 2 holds its PNG filename.
game.targetCountry = countries{row, 1};
game.spriteFile = countries{row, 2};

% Start with zero guesses out of six.
game.maxGuesses = 6;
game.guessesUsed = 0;

% Create an empty history spot for each try.
game.guessHistory = cell(1, game.maxGuesses);
% Store a true or false result for each guess.
game.guessCorrect = false(1, game.maxGuesses);
% The round starts in the playing state.
game.status = 'playing';
end
