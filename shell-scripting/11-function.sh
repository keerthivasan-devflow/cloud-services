
#! /bin/bash

# Here function keyword is optional.
function example() {
    echo "Hello World to Functional Programming in Shell Scripting"
}

example

# Pass arguments
function add(){
    echo `expr $1 + $2`
}

add 100 200