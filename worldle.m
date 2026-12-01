function worldle
% WORLDLE  Start the basic one-round MATLAB game for Part 6.
% Keep all the .m files together. Run this file again for another round.

gameData.game = startRound();
gameData.screen = showGameScreen(gameData.game, []);

% Store the game and its controls in the window for the Guess button.
guidata(gameData.screen.window, gameData);
end
