
#! /bin/bash

# Example 1 - Indexed Array
fruits=("apple" "banana" "carrot" "dates")

for fruit in "${fruits[@]}";
do
    echo $fruit
done

# Example 2 - Indexed Array Declaration using Indexes
declare -a numbers
numbers[0]=100
numbers[1]=200
numbers[2]=300

for number in "${numbers[@]}"
do
    echo $number
done

# Example 3 - Associative Array Declaration
declare -A fruitcolors
# fruitcolors[apple]="red"
# fruitcolors[banana]="yellow"
# fruitcolors[carrot]="orange"

fruitcolors=([apple]="red" [banana]="yellow" [carrot]="orange")

for fruitcolor in "${fruitcolors[@]}"
do  
 echo $fruitcolor
done