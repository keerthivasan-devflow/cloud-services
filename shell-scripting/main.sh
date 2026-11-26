#! /bin/bash

for number in {1..10}
do
  if [ $number -ne 5 ]
    then
      echo $number
    else
      continue
    fi
done