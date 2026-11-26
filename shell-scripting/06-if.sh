
#! /bin/bash

# (( )) evaluates expressions using integer arithmetic.
# It returns an exit status of 0 when the expression is true (non-zero).
# It returns an exit status of 1 when the expression is false (zero).
# Unlike [ ], arithmetic comparisons use operators such as <, >, == instead of -lt, -gt, -eq.

read -p "Enter a number : " number

if [ $number -lt 10 ] # Note: Always leave a space after or before [ ]
then
    echo "The number is less than 10"
fi

# This is also valid code
if [ $number -gt 10 ]; then
    echo "You're lucky!"
fi