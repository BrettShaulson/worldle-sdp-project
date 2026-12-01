function game = startRound()
% STARTROUND  Pick a random country and set up a new round.

% Each country has a simplified outline made from x and y points.
countries = {'Australia', 'Italy', 'Brazil'};
outlineX = {
    [0 1 3 4 5 6 7 8 8.5 9.5 10 11 10.5 9.5 8 7 6 4 3 1 0.5], ...
    [0 2 4 5 4.5 5 6 8 7.5 6.5 6 5.5 5 4 3 2 1 0], ...
    [0 1 1.5 2.5 3.5 4.5 5.5 6.5 8 9 8.5 7.5 6.5 6 5 4.5 4 3 2 1 0]};
outlineY = {
    [4 5.5 6 7 6.5 7 7 6 8.5 6.8 5.5 4.5 3 1.8 1 2 2.5 2 1.2 1 2.8], ...
    [7 8 8.5 8 7 6 5 3.5 2.8 3.5 2 0.5 0 1 2.5 4 6 5.5], ...
    [6 7 8.5 8 9 8.5 10 8.5 8 7 5.5 4.5 4 2.5 1.5 0 1.5 3.5 4.5 4.8 5.5]};

chosen = randi(length(countries));
game.targetCountry = countries{chosen};
game.outlineX = outlineX{chosen};
game.outlineY = outlineY{chosen};
game.maxGuesses = 6;
game.guessesUsed = 0;
game.guessHistory = cell(1, game.maxGuesses);
game.status = 'playing';
end
