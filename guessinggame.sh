#!/usr/bin/env bash
set -u

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

number_of_files=$(count_files | tr -d '[:space:]')

echo "Welcome to the Guessing Game!"
echo "How many regular files are in the current directory?"
echo "Enter a whole number. Type Ctrl+C to quit."

while true; do
    if ! IFS= read -r -p "Your guess: " guess; then
        echo
        echo "Input ended. Game closed."
        exit 1
    fi

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Invalid input. Please enter a non-negative whole number."
    elif (( ${#guess} > 9 )); then
        echo "Please enter a smaller number."
    else
        guess=$((10#$guess))

        if (( guess < number_of_files )); then
            echo "Too low! Try again."
        elif (( guess > number_of_files )); then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed correctly."
            break
        fi
    fi
done
