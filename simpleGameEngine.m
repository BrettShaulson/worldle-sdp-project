classdef simpleGameEngine < handle
    % A sprite is a small picture. A scene is a grid of sprites.
    % The engine loads the pictures, draws the grid, and reads player input.

    properties
        % Each list entry holds one sprite or that sprite's transparency.
        sprites = {};
        sprites_transparency = {};

        % Sprite size is in pixels. The default view is black at normal size.
        sprite_width = 0;
        sprite_height = 0;
        background_color = [0 0 0];
        zoom = 1;

        % These hold the game window and the image shown inside it.
        my_figure;
        my_image;
    end

    methods
        function obj = simpleGameEngine(spriteFile, spriteHeight, spriteWidth, zoom, backgroundColor)
            % Save the size of one sprite. Use the display defaults unless
            % the call also supplies a zoom or a background color.
            obj.sprite_height = spriteHeight;
            obj.sprite_width = spriteWidth;
            % nargin counts the inputs supplied to this call.
            if nargin >= 4
                obj.zoom = zoom;
            end
            if nargin >= 5
                obj.background_color = backgroundColor;
            end

            % Read the PNG, its color table if it has one, and its transparency.
            [sheet, colorMap, opacity] = imread(spriteFile);

            % Some PNGs store a number for each pixel. Look up each number
            % in the color table to get the red, green, and blue values.
            if ~isempty(colorMap)
                sheet = ind2rgb(sheet, colorMap);
            end

            % Copy a grayscale value into all three color channels.
            if size(sheet, 3) == 1
                sheet = repmat(sheet, 1, 1, 3);
            end
            % Store color values as whole numbers from 0 to 255.
            sheet = im2uint8(sheet);

            % An opacity of 0 is invisible. An opacity of 255 is fully visible.
            % If the PNG has no transparency, make every pixel fully visible.
            if isempty(opacity)
                opacity = repmat(uint8(255), size(sheet));
            else
                % Copy each pixel's opacity to its three color channels.
                opacity = repmat(im2uint8(opacity), 1, 1, 3);
            end

            % Count the sprites using their size and the one-pixel gaps.
            % The sheet has a gap between sprites and ends at the last sprite.
            % size(sheet, 1) counts pixel rows. size(sheet, 2) counts columns.
            spriteRows = floor((size(sheet, 1) + 1) / (spriteHeight + 1));
            spriteCols = floor((size(sheet, 2) + 1) / (spriteWidth + 1));

            % Read each row left to right. Save each picture and its matching
            % transparency in the same numbered spot in the two lists.
            for row = 1:spriteRows
                % Find the pixel rows for this row of sprites.
                rows = (row - 1) * (spriteHeight + 1) + (1:spriteHeight);
                for col = 1:spriteCols
                    % Find the pixel columns for this sprite.
                    cols = (col - 1) * (spriteWidth + 1) + (1:spriteWidth);
                    % The last colon keeps all three color channels.
                    obj.sprites{end + 1} = sheet(rows, cols, :);
                    obj.sprites_transparency{end + 1} = opacity(rows, cols, :);
                end
            end
        end

        function drawScene(obj, background, foreground)
            % Each number in the background grid picks a sprite from the list.
            % If a foreground grid is supplied, its sprites go on top.
            hasForeground = nargin >= 3;
            % Both grids need a sprite position for every tile.
            if hasForeground && ~isequal(size(background), size(foreground))
                error('The background and foreground grids must be the same size.');
            end

            % Multiply the number of tiles by the size of one sprite to get
            % the scene size in pixels. Each pixel holds three color values.
            height = obj.sprite_height;
            width = obj.sprite_width;
            [numRows, numCols] = size(background);
            % Create a blank RGB image large enough for all the tiles.
            scene = zeros(numRows * height, numCols * width, 3, 'uint8');

            % Fill an empty tile with the scene's background color. That
            % color will show through any transparent part of a sprite.
            emptyTile = zeros(height, width, 3, 'uint8');
            % Fill the red, green, and blue channels one at a time.
            for channel = 1:3
                emptyTile(:, :, channel) = obj.background_color(channel);
            end

            % Visit each grid spot. Use its row and column to find where
            % that tile belongs in the full image.
            for row = 1:numRows
                rows = (row - 1) * height + (1:height);
                for col = 1:numCols
                    cols = (col - 1) * width + (1:width);
                    % Start with an empty tile, draw the background sprite,
                    % then add the foreground sprite if supplied.
                    tile = obj.blendSprite(emptyTile, background(row, col));
                    if hasForeground
                        tile = obj.blendSprite(tile, foreground(row, col));
                    end
                    % Copy the finished tile to its pixel rows and columns.
                    scene(rows, cols, :) = tile;
                end
            end
            % Resize the image using the closest existing pixel colors.
            scene = imresize(scene, obj.zoom, 'nearest');

            % Open a game window if one has not been created or was closed.
            if isempty(obj.my_figure) || ~isgraphics(obj.my_figure, 'figure')
                % Save the key name when pressed and clear it when released.
                obj.my_figure = figure( ...
                    'KeyPressFcn', @(source, event) guidata(source, event.Key), ...
                    'KeyReleaseFcn', @(source, ~) guidata(source, 0));
                % The new window starts with no display image.
                obj.my_image = [];
            end

            % Create a display image the first time or when the size changes.
            % Otherwise, replace the pixels in the existing display image.
            if isempty(obj.my_image) || ~isgraphics(obj.my_image, 'image') || ...
                    ~isequal(size(obj.my_image.CData), size(scene))
                figure(obj.my_figure);
                obj.my_image = imshow(scene, 'InitialMagnification', 100);
            else
                obj.my_image.CData = scene;
            end
        end

        function key = getKeyboardInput(obj)
            % Bring the game window to the front so it can receive input.
            figure(obj.my_figure);

            % A mouse click returns 0. Keep waiting until a key is pressed.
            keyPressed = 0;
            while keyPressed == 0
                keyPressed = waitforbuttonpress;
            end
            % Return the name of the key that was pressed.
            key = obj.my_figure.CurrentKey;
        end

        function [row, col, button] = getMouseInput(obj)
            % Bring the game window to the front and read one click.
            figure(obj.my_figure);
            [x, y, button] = ginput(1);
            % Return empty coordinates if the input ended without a click.
            if isempty(x)
                row = [];
                col = [];
                return
            end

            % Multiply by the zoom to get the size of one tile on screen.
            tileHeight = obj.sprite_height * obj.zoom;
            tileWidth = obj.sprite_width * obj.zoom;
            % Read the size of the whole image after zooming.
            [sceneHeight, sceneWidth, ~] = size(obj.my_image.CData);

            % Divide the click position by the tile size and round up.
            % Clicks outside the scene use the nearest row or column.
            row = min(max(ceil(y / tileHeight), 1), sceneHeight / tileHeight);
            col = min(max(ceil(x / tileWidth), 1), sceneWidth / tileWidth);
        end
    end

    methods (Access = private)
        function tile = blendSprite(obj, tile, spriteID)
            % Use the sprite's opacity to choose how much of the sprite and
            % the tile underneath to show at each pixel.
            opacity = obj.sprites_transparency{spriteID};
            sprite = obj.sprites{spriteID};
            % The tile underneath uses the remaining opacity, 255 minus opacity.
            tile = sprite .* (opacity / 255) + tile .* ((255 - opacity) / 255);
        end
    end
end
