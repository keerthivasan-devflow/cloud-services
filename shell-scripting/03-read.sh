#! /bin/bash

# echo "What is your name"
# read NAME
# echo "I am Mr.$NAME"

# echo "What is your name"
# read AGE
# echo "I am $AGE years old."

read -p "What is your name" NAME
echo "I am Mr.$NAME"

read -p "What is your name" AGE
echo "I am $AGE years old."

read -r -s -n 8 -t 5 -p "Enter the text : " text
echo $text