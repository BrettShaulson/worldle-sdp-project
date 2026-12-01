function screen = showGameScreen(game, screen)
% SHOWGAMESCREEN  Build the window once and update it after each guess.

if isempty(screen)
    % Draw the outline and put the controls in the window.
    screen = struct();
    screen.window = figure('Name', 'Worldle', 'NumberTitle', 'off', ...
        'MenuBar', 'none', 'ToolBar', 'none', 'Resize', 'off', ...
        'Position', [100 100 520 535]);
    outlineAxes = axes('Parent', screen.window, 'Units', 'pixels', ...
        'Position', [110 305 300 185]);
    fill(outlineAxes, game.outlineX, game.outlineY, 'k');
    axis(outlineAxes, 'equal');
    axis(outlineAxes, 'off');
    uicontrol(screen.window, 'Style', 'text', 'String', 'Which country is this?', ...
        'FontSize', 15, 'Position', [30 495 460 26]);

    screen.guessBox = uicontrol(screen.window, 'Style', 'edit', ...
        'HorizontalAlignment', 'left', 'Position', [30 265 340 32]);
    screen.guessButton = uicontrol(screen.window, 'Style', 'pushbutton', ...
        'String', 'Guess', 'Position', [380 265 110 32], 'Callback', @submitGuess);
    screen.guessCount = uicontrol(screen.window, 'Style', 'text', ...
        'Position', [30 230 460 25]);

    % Make one empty row for each possible guess.
    screen.guessRows = cell(1, game.maxGuesses);
    for row = 1:game.maxGuesses
        rowBottom = 225 - 25 * row;
        screen.guessRows{row} = uicontrol(screen.window, 'Style', 'text', ...
            'String', sprintf('%d.', row), 'HorizontalAlignment', 'left', ...
            'Position', [30 rowBottom 460 23]);
    end
    screen.resultText = uicontrol(screen.window, 'Style', 'text', 'String', '', ...
        'FontSize', 13, 'Position', [30 20 460 35]);
end

% Show the updated count and any guesses already made.
set(screen.guessCount, 'String', ...
    sprintf('Guesses used: %d / %d', game.guessesUsed, game.maxGuesses));
for row = 1:game.guessesUsed
    set(screen.guessRows{row}, 'String', game.guessHistory{row});
end

% Show the result and turn off the guess controls when the round ends.
message = '';
if strcmp(game.status, 'win')
    message = 'You Win!';
elseif strcmp(game.status, 'loss')
    message = ['Game Over. The country was ' game.targetCountry '.'];
end
if ~isempty(message)
    set(screen.resultText, 'String', message);
    set(screen.guessBox, 'Enable', 'off');
    set(screen.guessButton, 'Enable', 'off');
end
end
