
#! /bin/bash

read -p "Enter a number : " NUMBER

if [ $NUMBER -gt 0 ]
then
    if [ $NUMBER -lt 10 ]
    then
        echo "Number is between the range of 1 to 10"
    else
        echo "The number is greater than or equal to 10"
    fi
else
    if [ $NUMBER -lt 0 ]
    then
        echo "The number is negative"
    else
        echo "Number is 0"
    fi
fi