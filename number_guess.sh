#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

NAME=$($PSQL "SELECT user_id, username FROM players WHERE username='$USERNAME'")

if [[ -z $NAME ]]
then
  INSERTUSER=$($PSQL "INSERT INTO players(username) VALUES('$USERNAME')")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  $PSQL "WITH query_player AS ( SELECT n_guess FROM players JOIN game USING(user_id) WHERE username='$USERNAME') 
         SELECT count(*), MIN(n_guess) FROM query_player ;" | while IFS="|" read GAMES_PLAYED BEST_GAME
  do
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done
fi

U_ID=$($PSQL "SELECT user_id FROM players WHERE username='$USERNAME'")

secret_num=$((RANDOM%1000 +1))

echo "Guess the secret number between 1 and 1000:"
read guess 

until [[ $guess =~ ^[0-9]+$ ]]
do
  echo "That is not an integer, guess again:"
  read guess
done


i=1
until [[ $guess -eq $secret_num ]]
do
  if [[ $guess -gt $secret_num ]]
  then
    echo "It's lower than that, guess again:"
  else 
    echo "It's higher than that, guess again:"
  fi
  read guess
  i=$((i+1))
done
echo "You guessed it in $i tries. The secret number was $secret_num. Nice job!"
INSERTEND=$($PSQL "INSERT INTO game(user_id, n_guess) VALUES($U_ID, $i)")



