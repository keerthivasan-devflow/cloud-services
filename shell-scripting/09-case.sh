#! /bin/bash

read -p "Enter a number : " number

case $number in
    1) echo "You entered one";;
    2) echo "You entered two";;
    3) echo "You entered three";;
    *) echo "Enter a number between 1 and 3";; # This should be defined at the end of the script
esac

# Example 2
read -p "Enter a car name : " car

case $car in
    "volvo") 
        echo "I have 15 lakhs"
        echo "I need to buy a volvo car";;
    "bmw") echo "I am going to buy a BMW car";;
    "swift") echo "I am very poor, so I will buy a swift car";;
    *) echo "Enter a valid car name to buy!";;
esac