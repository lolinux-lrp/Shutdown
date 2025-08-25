#!/bin/bash

cols=$(tput cols)
lines=$(tput lines)
chars="01"
red="\033[1;31m"   # Bright Red Color
reset="\033[0m"

clear

# Hide cursor
tput civis

# Initialize random starting positions for each column
for ((i=0; i<cols; i++)); do
    drops[$i]=$((RANDOM % lines))
done

# Handle Ctrl+C 
trap "tput cnorm; clear; exit" SIGINT

while true; do
    for ((i=0; i<cols; i++)); do
        # Random chance to print in this column for sparseness
        if ((RANDOM % 5 == 0)); then
            # Move cursor to the current drop position
            tput cup ${drops[$i]} $i

            # Print a random red character
            printf "${red}%s${reset}" "${chars:RANDOM%${#chars}:1}"

            # Move the drop one step down
            drops[$i]=$(( (drops[$i] + 1) % lines ))
        fi
    done
    sleep 0.03
done

