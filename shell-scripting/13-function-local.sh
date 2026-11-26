
#! /bin/bash

# 'local' keyword
function example() {
  local  NAME=$1
    echo "Welcome Mr.$NAME"
}

# NAME="keerthivasan"
# echo "He is Mr.$NAME"
# example $NAME
# echo "$NAME is arriving now."

NAME="keerthivasan"
echo "He is Mr.$NAME"
example "Anupriya"
echo "$NAME is arriving now."