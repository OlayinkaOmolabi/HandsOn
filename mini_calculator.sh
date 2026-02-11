#!/bin/bash

################################################################################
# Script Name: mini_calculator.sh
# Description: This script demonstrates calaculator behvior where the user inputs some values and perform basic Arithmetric operator on them.
# Author: Olayinka Omolabi
# Date: 2026-02-10
# Version: 1.0
####################################################
#!/bin/bash

# Function for addition
add() {
    echo "Result: $(($1 + $2))"
}

# Function for subtraction
subtract() {
    echo "Result: $(($1 - $2))"
}

# Function for multiplication
multiply() {
    echo "Result: $(($1 * $2))"
}

# Function for division
divide() {
    if [ $2 -eq 0 ]; then
        echo "Error! Division by zero."
    else
        echo "Result: $(($1 / $2))"
    fi
}

# Function to collect two numbers
get_numbers() {
    while true; do
        read -p "Enter first number: " num1
        read -p "Enter second number: " num2

        # Validate that the input is a valid number (integer)
        if ! [[ "$num1" =~ ^-?[0-9]+$ ]] || ! [[ "$num2" =~ ^-?[0-9]+$ ]]; then
            echo "Invalid input. Please enter valid numbers (integers)."
        else
            break
        fi
    done
}

# Menu
echo "Simple Calculator"
echo "Select operation:"
echo "1. Add"
echo "2. Subtract"
echo "3. Multiply"
echo "4. Divide"

while true; do
    read -p "Enter choice (1/2/3/4) or 'q' to quit: " choice

    if [ "$choice" == "q" ]; then
        echo "Exiting the calculator. Goodbye!"
        break
    fi

    if [[ ! "$choice" =~ ^[1-4]$ ]]; then
        echo "Invalid input. Please choose 1, 2, 3, 4, or 'q' to quit."
        continue
    fi

    # Collect two valid numbers
    get_numbers $num1 $num2

    case $choice in
        1) add $num1 $num2 ;;
        2) subtract $num1 $num2 ;;
        3) multiply $num1 $num2 ;;
        4) divide $num1 $num2 ;;
    esac
done
