
#! /bin/bash

# The external command 'expr' is primarily used to evaluate expressions such as arithmetic calculations 
# and expects valid numeric operands when performing arithmetic operations.

# If non-numeric values are passed then it will produce an error.

# 1. Use `expr` along with backticks to perform arithmetic operations.
# 2. The `*` operator must be escaped. Therefore use `\*` when using `expr`.

read -p "Enter a value : " num1
read -p "Enter a value : " num2

echo `expr $num1 + $num2`  # Addition
echo `expr $num1 - $num2`  # Subtraction
echo `expr $num1 \* $num2` # Multiplication
echo `expr $num1 / $num2`  # Division
echo `expr $num1 % $num2`  # Modulus

echo $((a + b))     # preferred
echo $(($a + $b))   # works, but unnecessary