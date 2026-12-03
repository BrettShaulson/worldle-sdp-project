classdef simpleGameEngine < handle
    % Load PNG sprites, draw tile scenes, and read player input.

    properties
        sprites = {};
        sprites_transparency = {};
        sprite_width = 0;
        sprite_height = 0;
        background_color = [0 0 0];
        zoom = 1;
        my_figure;
        my_image;
    end

    methods
        function obj = simpleGameEngine(spriteFile, spriteHeight, spriteWidth, zoom, backgroundColor)
            % Store the sprite size, zoom, and background color.
            obj.sprite_height = spriteHeight;
            obj.sprite_width = spriteWidth;
            if nargin >= 4
                obj.zoom = zoom;
            end
            if nargin >= 5
                obj.background_color = backgroundColor;
            end

            % Convert indexed and grayscale PNGs to RGB.
            [sheet, colorMap, opacity] = imread(spriteFile);
            if ~isempty(colorMap)
                sheet = ind2rgb(sheet, colorMap);
            end
            if size(sheet, 3) == 1
                sheet = repmat(sheet, 1, 1, 3);
            end
            sheet = im2uint8(sheet);

            % Use full opacity if the PNG has no transparency channel.
            if isempty(opacity)
                opacity = repmat(uint8(255), size(sheet));
            else
                opacity = repmat(im2uint8(opacity), 1, 1, 3);
            end

            % Read the sprites from left to right, skipping the one-pixel gaps.
            spriteRows = floor((size(sheet, 1) + 1) / (spriteHeight + 1));
            spriteCols = floor((size(sheet, 2) + 1) / (spriteWidth + 1));
            for row = 1:spriteRows
                rows = (row - 1) * (spriteHeight + 1) + (1:spriteHeight);
                for col = 1:spriteCols
                    cols = (col - 1) * (spriteWidth + 1) + (1:spriteWidth);
                    obj.sprites{end + 1} = sheet(rows, cols, :);
                    obj.sprites_transparency{end + 1} = opacity(rows, cols, :);
                end
            end
        end

        function drawScene(obj, background, foreground)
            % Draw a background grid and an optional foreground grid.
            hasForeground = nargin >= 3;
            if hasForeground && ~isequal(size(background), size(foreground))
                error('The background and foreground grids must be the same size.');
            end

            height = obj.sprite_height;
            width = obj.sprite_width;
            [numRows, numCols] = size(background);
            scene = zeros(numRows * height, numCols * width, 3, 'uint8');

            % Fill an empty tile with the scene's background color.
            emptyTile = zeros(height, width, 3, 'uint8');
            for channel = 1:3
                emptyTile(:, :, channel) = obj.background_color(channel);
            end

            % Draw the sprites on each tile and copy the tile into the scene.
            for row = 1:numRows
                rows = (row - 1) * height + (1:height);
                for col = 1:numCols
                    cols = (col - 1) * width + (1:width);
                    tile = obj.blendSprite(emptyTile, background(row, col));
                    if hasForeground
                        tile = obj.blendSprite(tile, foreground(row, col));
                    end
                    scene(rows, cols, :) = tile;
                end
            end
            scene = imresize(scene, obj.zoom, 'nearest');

            if isempty(obj.my_figure) || ~isgraphics(obj.my_figure, 'figure')
                % Keep keyboard input in the game window.
                obj.my_figure = figure( ...
                    'KeyPressFcn', @(source, event) guidata(source, event.Key), ...
                    'KeyReleaseFcn', @(source, ~) guidata(source, 0));
                obj.my_image = [];
            end

            % Reuse the image when the scene size stays the same.
            if isempty(obj.my_image) || ~isgraphics(obj.my_image, 'image') || ...
                    ~isequal(size(obj.my_image.CData), size(scene))
                figure(obj.my_figure);
                obj.my_image = imshow(scene, 'InitialMagnification', 100);
            else
                obj.my_image.CData = scene;
            end
        end

        function key = getKeyboardInput(obj)
            % Wait for a keypress and skip mouse clicks.
            figure(obj.my_figure);
            keyPressed = 0;
            while keyPressed == 0
                keyPressed = waitforbuttonpress;
            end
            key = obj.my_figure.CurrentKey;
        end

        function [row, col, button] = getMouseInput(obj)
            % Read one input position in the scene window.
            figure(obj.my_figure);
            [x, y, button] = ginput(1);
            if isempty(x)
                row = [];
                col = [];
                return
            end

            % Convert the pixel position to a tile and keep it inside the scene.
            tileHeight = obj.sprite_height * obj.zoom;
            tileWidth = obj.sprite_width * obj.zoom;
            [sceneHeight, sceneWidth, ~] = size(obj.my_image.CData);
            row = min(max(ceil(y / tileHeight), 1), sceneHeight / tileHeight);
            col = min(max(ceil(x / tileWidth), 1), sceneWidth / tileWidth);
        end
    end

    methods (Access = private)
        function tile = blendSprite(obj, tile, spriteID)
            % Composite the sprite over the tile using its opacity.
            opacity = obj.sprites_transparency{spriteID};
            sprite = obj.sprites{spriteID};
            tile = sprite .* (opacity / 255) + tile .* ((255 - opacity) / 255);
        end
    end
end
