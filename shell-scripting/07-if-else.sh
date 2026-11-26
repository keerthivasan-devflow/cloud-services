#! /bin/bash

read -p "Enter a number : " NUMBER
if [ $NUMBER -lt 10 ]
then
    echo "You're lucky"
else
    echo "You lose!"
fi