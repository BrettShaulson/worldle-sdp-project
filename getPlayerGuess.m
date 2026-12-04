function guess = getPlayerGuess(scene, screen)
% Read one country guess from the keyboard. An empty result means quit.

guess = '';
maxLength = 24;

% Keep reading keys while the game window is open.
while isgraphics(scene.my_figure)
    try
        key = lower(getKeyboardInput(scene));
    catch inputError
        % Stop if the window closed while the engine was waiting for a key.
        if ~isgraphics(scene.my_figure)
            break
        end
        rethrow(inputError)
    end

    % Change the engine's name for the spacebar into a space character.
    if strcmp(key, 'space')
        key = ' ';
    end

    oldGuess = guess;
    if strcmp(key, 'escape')
        close(scene.my_figure);
        break
    elseif strcmp(key, 'return')
        % Trim spaces and submit only if the player typed a name.
        guess = strtrim(guess);
        if ~isempty(guess)
            return
        end
    elseif strcmp(key, 'backspace') && ~isempty(guess)
        % Delete the last character.
        guess(end) = [];
    elseif length(guess) < maxLength && length(key) == 1
        % Add letters and spaces until the guess reaches 24 characters.
        if isletter(key) || key == ' '
            guess = [guess key];
        end
    end

    % Update the entry label when the typed text changes.
    if ~strcmp(guess, oldGuess)
        screen.entry.String = ['Guess  ' guess '_'];
        drawnow
    end
end

% Discard the unfinished guess when the player quits.
guess = '';
end
