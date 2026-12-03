function screen = showGameScreen(scene, game, screen)
% SHOWGAMESCREEN Draw the country and update the labels beside it.

if isempty(screen)
    % The engine loaded just one image, so its sprite number is 1.
    drawScene(scene, 1);
    set(scene.my_figure, 'Name', 'Worldle', 'NumberTitle', 'off', ...
        'Color', 'white', 'DefaultTextColor', 'black', 'MenuBar', 'none', 'ToolBar', 'none', ...
        'Units', 'pixels', 'Position', [100 100 640 340]);

    % Move the sprite down below the title. Give the axes enough room to
    % place the guess labels to the right of the image.
    boardAxes = get(scene.my_image, 'Parent');
    set(scene.my_image, 'XData', [32 287], 'YData', [70 325]);
    set(boardAxes, 'Units', 'normalized', 'Position', [0 0 1 1], ...
        'XLim', [0.5 640.5], 'YLim', [0.5 340.5]);

    % Put the title and instructions beside the sprite using MATLAB text.
    text(boardAxes, 22, 32, 'Worldle', 'FontSize', 20, 'FontWeight', 'bold');
    text(boardAxes, 22, 60, 'Guess the country from its outline.', 'FontSize', 10);
    screen.count = text(boardAxes, 342, 32, '', 'FontSize', 13, 'FontWeight', 'bold');

    % Create six labels once, then reuse them every time a guess comes in.
    screen.history = cell(1, game.maxGuesses);
    for row = 1:game.maxGuesses
        y = 62 + 22 * (row - 1);
        screen.history{row} = text(boardAxes, 342, y, '', 'FontSize', 9, 'FontName', 'FixedWidth');
    end
    screen.entry = text(boardAxes, 342, 218, '', 'FontSize', 10, 'FontName', 'FixedWidth');
    screen.hint = text(boardAxes, 342, 258, '', 'FontSize', 10);
end

% Show each guess on its own line and keep unused lines visible so the
% player can see how many chances are left.
count = sprintf('Guesses used  %d / %d', game.guessesUsed, game.maxGuesses);
set(screen.count, 'String', count);
for row = 1:game.maxGuesses
    label = sprintf('%d.  --', row);
    if row <= game.guessesUsed
        feedback = 'Incorrect';
        if game.guessCorrect(row)
            feedback = 'Correct';
        end
        label = sprintf('%d.  %s (%s)', row, game.guessHistory{row}, feedback);
    end
    set(screen.history{row}, 'String', label);
end

% Reuse the entry area for the final result once the round ends.
if strcmp(game.status, 'playing')
    entry = 'Guess  _';
    hint = {'Type a country and press Enter.', 'Backspace edits. Escape quits.'};
else
    if strcmp(game.status, 'win')
        entry = ['You win! It was ' game.targetCountry '.'];
    else
        entry = ['Game over. It was ' game.targetCountry '.'];
    end
    hint = 'Run worldle to play again.';
end
set(screen.entry, 'String', entry, 'Interpreter', 'none');
set(screen.hint, 'String', hint);
drawnow
end
