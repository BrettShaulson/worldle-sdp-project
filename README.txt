Worldle SDP Project

Run the game
Keep all seven .m files in the same folder. Open that folder in MATLAB and
run worldle.m. Run it again to start another round.

Game plan
1. Pick a random country and show its outline.
2. Let the player type a country and click Guess.
3. Save the guess, show whether it was right or wrong, and update the count.
4. End the round on a correct guess or after six wrong guesses. Reveal the
   correct country if the player runs out of guesses.

Files
worldle.m          Starts the app.
startRound.m       Picks a country and sets up a new round.
showGameScreen.m   Draws the outline and updates the screen.
getPlayerGuess.m   Reads the text from the guess box.
submitGuess.m      Handles a click on the Guess button.
processGuess.m     Checks, counts, and saves the guess.
checkRoundStatus.m Decides whether the round is still going, won, or lost.

Next steps
1. Add a direction arrow and distance in kilometers after a wrong guess.
2. Add more country outlines.
3. Test a win, a win on the sixth guess, and a loss in MATLAB.
