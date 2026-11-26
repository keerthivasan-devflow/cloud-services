#! /bin/bash

# Function arguments and command-line arguments are two different values.
# If $1, $2, ..., $N are accessed outside a function, they refer to the command-line arguments passed to the script.
# If $1, $2, ..., $N are accessed inside a function, they refer to the arguments passed to that function during the function call.
function example() {
    echo "The passed value is $1"
}

echo "The command-line argument value is $1"
example 100 # Passes 100 directly as an argument to the function. This is a function argument, independent of command-line arguments.
example $1 # Although both may receive the same value, function arguments and command-line arguments are different concepts.

# Execute: ./main.sh 50
# Execute: ./main.sh