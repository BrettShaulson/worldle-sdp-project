function game = startRound()
% STARTROUND Choose a country and create the starting game data.

% Keep the country names and downloaded image names in the same order.
% Picking one index selects both the answer and the matching picture.
countries = {'Australia', 'Italy', 'Brazil'};
spriteFiles = {'au.png', 'it.png', 'br.png'};
countryNumber = randi(length(countries));
game.targetCountry = countries{countryNumber};
game.spriteFile = spriteFiles{countryNumber};

% Set aside one spot for each guess and one flag to tell whether it was
% correct. The board only displays the spots the player has used.
game.maxGuesses = 6;
game.guessesUsed = 0;
game.guessHistory = cell(1, game.maxGuesses);
game.guessCorrect = false(1, game.maxGuesses);
game.status = 'playing';
end
