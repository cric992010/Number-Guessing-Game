#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=numbergame -t --no-align -c"

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))   # 1..1000

echo "Enter your username:"
read USERNAME

USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")

ROW=$($PSQL "
  SELECT u.user_id,
         u.username,
         (SELECT COUNT(*)        FROM games g WHERE g.user_id=u.user_id) AS games_played,
         COALESCE((SELECT MIN(guesses) FROM games g WHERE g.user_id=u.user_id), 0) AS best_game
  FROM users u
  WHERE u.username='$USERNAME';
")

if [[ -z "$ROW" ]]; then

  $PSQL "INSERT INTO users(username) VALUES('$USERNAME');" >/dev/null
  echo "Welcome, $USERNAME! It looks like this is your first time here."

  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
else

  IFS='|' read -r USER_ID DB_USERNAME GAMES_PLAYED BEST_GAME <<< "$ROW"
  echo "Welcome back, $DB_USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi


echo "Guess the secret number between 1 and 1000:"

while [[ $SECRET_NUMBER != $INPUT_NUMBER ]]; do
read INPUT_NUMBER

  if ! [[ $INPUT_NUMBER =~ ^-?[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((GUESSES++))

  if (( INPUT_NUMBER < SECRET_NUMBER )); then
    echo "It's higher than that, guess again:"
  elif (( INPUT_NUMBER > SECRET_NUMBER )); then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    VALUE_OF_GUESSES=$($PSQL "INSERT INTO games(user_id, guesses) VALUES('$USER_ID', '$GUESSES');");
    break
  fi

done

