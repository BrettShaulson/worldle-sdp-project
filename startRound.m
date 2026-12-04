function game = startRound()
% Pick a country and reset the guess count and history.

% Each row pairs a country name with its picture file.
countries = {'Australia', 'au.png';
             'Italy',     'it.png';
             'Brazil',    'br.png'};

% Pick a random row and read the name and file from its two columns.
row = randi(size(countries, 1));
game.targetCountry = countries{row, 1};
game.spriteFile = countries{row, 2};

% Start with zero guesses out of six.
game.maxGuesses = 6;
game.guessesUsed = 0;

% Reserve one spot for each guess and one flag for whether it was correct.
game.guessHistory = cell(1, game.maxGuesses);
game.guessCorrect = false(1, game.maxGuesses);
game.status = 'playing';
end
