function guess = getPlayerGuess(scene, screen)
% GETPLAYERGUESS Read letters from the game window until Enter is pressed.
% Return an empty guess if the player chooses to quit instead.

guess = '';
maxLength = 24;  % The entry row has space for a 24-character guess.

while isgraphics(scene.my_figure)
    % The engine waits here for one key in the game window. Closing the
    % window while it waits can interrupt the call, so check the figure.
    try
        key = lower(getKeyboardInput(scene));
    catch inputError
        if ~isgraphics(scene.my_figure)
            break
        end
        rethrow(inputError)
    end

    oldGuess = guess;
    if strcmp(key, 'escape')
        close(scene.my_figure);
        break
    elseif strcmp(key, 'return')
        % A blank or all-space entry should not use one of the attempts.
        guess = strtrim(guess);
        if ~isempty(guess)
            return
        end
    elseif strcmp(key, 'backspace') && ~isempty(guess)
        guess(end) = [];
    elseif strcmp(key, 'space') && length(guess) < maxLength
        guess = [guess ' '];
    elseif length(key) == 1 && key >= 'a' && key <= 'z' && ...
            length(guess) < maxLength
        guess = [guess key];
    end

    % Update the entry label when a key changes the guess. The image
    % stays in place while the player types.
    if ~strcmp(guess, oldGuess)
        set(screen.entry, 'String', ['Guess  ' guess '_']);
        drawnow
    end
end

% Escape and closing the window both discard the unfinished guess.
guess = '';
end
