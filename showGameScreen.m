function screen = showGameScreen(scene, game, screen)
% Draw the country outline and update the text beside it.
% scene holds the engine. game stores the country, guesses, and round status.
% screen stores the labels so later calls can update their text.

% Create the window and labels on the first call, when screen is empty.
if isempty(screen)
    % The selected PNG contains one picture, so it is sprite number 1.
    drawScene(scene, 1);

    % Set the window title and colors, hide the menus, and set its size.
    % Position lists the left edge, bottom edge, width, and height in pixels.
    set(scene.my_figure, 'Name', 'Worldle', 'NumberTitle', 'off', ...
        'Color', 'white', 'DefaultTextColor', 'black', 'MenuBar', 'none', 'ToolBar', 'none', ...
        'Units', 'pixels', 'Position', [100 100 640 340]);

    % Get the axes, which place the picture and text in the same area.
    boardAxes = get(scene.my_image, 'Parent');

    % Put the picture below the title on the left. Set the axes limits to
    % the full window size so there is space for the labels on the right.
    set(scene.my_image, 'XData', [32 287], 'YData', [70 325]);
    set(boardAxes, 'Units', 'normalized', 'Position', [0 0 1 1], ...
        'XLim', [0.5 640.5], 'YLim', [0.5 340.5]);

    % Put the title and clue above the picture. For each text label, the
    % first two numbers give its horizontal and vertical position.
    text(boardAxes, 22, 32, 'Worldle', 'FontSize', 20, 'FontWeight', 'bold');
    text(boardAxes, 22, 60, 'Guess the country from its outline.', 'FontSize', 10);

    % Make an empty label for the guess count at the top right.
    screen.count = text(boardAxes, 342, 32, '', 'FontSize', 13, 'FontWeight', 'bold');

    % Make one history label for each allowed guess, 22 pixels apart.
    % Save the labels in order so each guess goes on the correct line.
    screen.history = cell(1, game.maxGuesses);
    for row = 1:game.maxGuesses
        y = 62 + 22 * (row - 1);
        screen.history{row} = text(boardAxes, 342, y, '', 'FontSize', 9, 'FontName', 'FixedWidth');
    end

    % Make labels for the typed guess and the controls below the history.
    screen.entry = text(boardAxes, 342, 218, '', 'FontSize', 10, 'FontName', 'FixedWidth');
    screen.hint = text(boardAxes, 342, 258, '', 'FontSize', 10);
end

% Make the count label by putting the used and allowed guesses into the
% two number spots marked %d.
count = sprintf('Guesses used  %d / %d', game.guessesUsed, game.maxGuesses);
set(screen.count, 'String', count);

% Start each history line with dashes. If the player used that turn,
% replace the dashes with the guess and its result.
for row = 1:game.maxGuesses
    label = sprintf('%d.  --', row);
    if row <= game.guessesUsed
        % Use the saved result for this guess to choose the feedback text.
        feedback = 'Incorrect';
        if game.guessCorrect(row)
            feedback = 'Correct';
        end
        label = sprintf('%d.  %s (%s)', row, game.guessHistory{row}, feedback);
    end
    set(screen.history{row}, 'String', label);
end

% While the round is active, show an empty guess line and the controls.
% After a win or loss, show the answer and how to start a new round.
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

% Show the underscore as a regular character and refresh the screen.
set(screen.entry, 'String', entry, 'Interpreter', 'none');
set(screen.hint, 'String', hint);
drawnow
end
