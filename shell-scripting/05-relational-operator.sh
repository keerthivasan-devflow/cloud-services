#! /bin/bash

# 1. Use arithmetic expansion `$(( ))`, which is the preferred approach. 
# 2. Variables can be used without `$` inside parantheses.
# 3. `$[ ]` is an older, deprecated form of arithmetic expansion.

a=10
b=20
c=10
echo $((a != b)) 
echo $((a == c))
echo $((a > b))
echo $((a < b))
echo $((a <= c))
echo $((a >= c))