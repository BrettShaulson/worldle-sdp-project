function guess = getPlayerGuess(scene, screen)
% Read one country guess from the keyboard. An empty result means quit.

% Start with an empty entry and a 24-character limit.
guess = '';
maxLength = 24;

% Keep reading keys while the game window is open.
while isgraphics(scene.my_figure)
    try
        % Wait for one key and read its name in lowercase.
        key = lower(getKeyboardInput(scene));
    catch inputError
        % Stop if the window closed while the engine was waiting for a key.
        if ~isgraphics(scene.my_figure)
            break
        end
        % Pass any other error back to MATLAB.
        rethrow(inputError)
    end

    % Change the engine's name for the spacebar into a space character.
    if strcmp(key, 'space')
        key = ' ';
    end

    % Keep the text from before this key was pressed.
    oldGuess = guess;
    if strcmp(key, 'escape')
        % Escape closes the game window.
        close(scene.my_figure);
        break
    elseif strcmp(key, 'return')
        % Enter removes spaces from the beginning and end.
        guess = strtrim(guess);
        % A blank entry stays in the input loop.
        if ~isempty(guess)
            return
        end
    elseif strcmp(key, 'backspace') && ~isempty(guess)
        % Delete the last character.
        guess(end) = [];
    elseif length(guess) < maxLength && length(key) == 1
        % Accept only a letter or a space when there is room.
        if isletter(key) || key == ' '
            guess = [guess key];
        end
    end

    % Update the entry label when the typed text changes.
    if ~strcmp(guess, oldGuess)
        % The underscore marks where the next character will appear.
        screen.entry.String = ['Guess  ' guess '_'];
        % Display the new text before waiting for another key.
        drawnow
    end
end

% Discard the unfinished guess when the player quits.
guess = '';
end
