#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer."
    elif [ "$guess" -lt "$number_of_files" ]; then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$number_of_files" ]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
