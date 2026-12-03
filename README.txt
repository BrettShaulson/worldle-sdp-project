Worldle SDP Project

How to play
1. Unzip the project and open the worldle-sge folder in MATLAB.
2. Keep the MATLAB files and the sprites folder together.
3. Run worldle from the Command Window or run worldle.m in the Editor.
4. Click the game window if needed. Type a country and press Enter.
   Backspace edits the guess and Escape quits. Blank guesses are ignored.
5. Guess the country in six tries. Run worldle again for another round.

The class engine uses MATLAB's Image Processing Toolbox. The game opens
the included PNG files on your computer, so it can run offline.

How the files work together
worldle.m             Starts a round and runs the main game loop.
startRound.m          Chooses a country and its PNG and sets up the round.
showGameScreen.m      Draws the sprite and updates the guess labels.
getPlayerGuess.m      Reads keys using the engine's getKeyboardInput.
submitGuess.m         Processes a guess and checks if the round is over.
processGuess.m        Counts a guess and saves the result.
checkRoundStatus.m    Returns playing, win, or loss.
simpleGameEngine.m    The class engine with support for indexed PNG files.

Image credits
The existing country sprites come from Mapsicon by djaiss. The original
downloaded PNGs are included in the sprites folder. Each file is one
256-by-256 black silhouette with a transparent background. The Simple
Game Engine displays the selected sprite on white.

Australia (au.png)    https://github.com/djaiss/mapsicon/blob/master/all/au/256.png
Italy (it.png)        https://github.com/djaiss/mapsicon/blob/master/all/it/256.png
Brazil (br.png)       https://github.com/djaiss/mapsicon/blob/master/all/br/256.png
Source and terms      https://github.com/djaiss/mapsicon#license
