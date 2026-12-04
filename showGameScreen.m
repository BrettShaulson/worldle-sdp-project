function screen = showGameScreen(scene, game, screen)
% Draw the country outline and update the text beside it.
% screen stores the labels so they can be reused after each guess.

% Create the window and labels once, at the start of the round.
if isempty(screen)
    % The PNG contains one sprite, numbered 1.
    drawScene(scene, 1);

    % Set the window title, colors, and size.
    window = scene.my_figure;
    set(window, 'Name', 'Worldle', 'NumberTitle', 'off', ...
        'Color', 'white', 'DefaultTextColor', 'black');
    % Position gives the left edge, bottom edge, width, and height.
    set(window, 'MenuBar', 'none', 'ToolBar', 'none', ...
        'Units', 'pixels', 'Position', [100 100 640 340]);

    % Put the picture on the left and leave space for text on the right.
    picture = scene.my_image;
    % The axes give the picture and labels a shared set of coordinates.
    boardAxes = picture.Parent;
    picture.XData = [32 287];
    picture.YData = [70 325];
    set(boardAxes, 'Units', 'normalized', 'Position', [0 0 1 1], ...
        'XLim', [0.5 640.5], 'YLim', [0.5 340.5]);

    % The two numbers in each text call are its x and y positions.
    text(boardAxes, 22, 32, 'Worldle', 'FontSize', 20, 'FontWeight', 'bold');
    text(boardAxes, 22, 60, 'Guess the country from its outline.', 'FontSize', 10);
    % Save the labels that change as the player guesses.
    screen.count = text(boardAxes, 342, 32, '', 'FontSize', 13, 'FontWeight', 'bold');
    screen.history = text(boardAxes, 342, 55, '', 'VerticalAlignment', 'top', ...
        'FontSize', 9, 'FontName', 'FixedWidth');
    % Display the underscore in the entry line as a plain character.
    screen.entry = text(boardAxes, 342, 218, '', 'FontSize', 10, ...
        'FontName', 'FixedWidth', 'Interpreter', 'none');
    screen.hint = text(boardAxes, 342, 258, '', 'FontSize', 10);
end

% Show how many guesses the player has used.
% Each %d is filled with one number.
screen.count.String = sprintf('Guesses used  %d / %d', game.guessesUsed, game.maxGuesses);

% Build one line of text per guess. Unused lines show dashes.
guessLines = cell(1, game.maxGuesses);
for row = 1:game.maxGuesses
    % A row beyond the current count is still empty.
    if row > game.guessesUsed
        guessLines{row} = sprintf('%d.  --', row);
    elseif game.guessCorrect(row)
        guessLines{row} = sprintf('%d.  %s (Correct)', row, game.guessHistory{row});
    else
        guessLines{row} = sprintf('%d.  %s (Incorrect)', row, game.guessHistory{row});
    end
end
% Put all guess lines in the same history label.
screen.history.String = guessLines;

% Show the entry line during play or the result when the round ends.
screen.hint.String = 'Run worldle to play again.';
if strcmp(game.status, 'playing')
    screen.entry.String = 'Guess  _';
    screen.hint.String = {'Type a country and press Enter.', 'Backspace edits. Escape quits.'};
elseif strcmp(game.status, 'win')
    screen.entry.String = ['You win! It was ' game.targetCountry '.'];
else
    screen.entry.String = ['Game over. It was ' game.targetCountry '.'];
end
% Show the updated labels immediately.
drawnow
end
