#! /bin/bash

#################################################################################################
# A. VARIABLES
#################################################################################################

# 1. Variable names must start with a letter or underscore and subsequent characters can be alphanumerics.
# 2. By convention, shell-script often use uppercase to declare a variable name.
# 3. Spaces are not allowed around = during variable assignment.
# 4. Use $ to access the value of a variable.

a='Alice'
b=26
echo "She is $a and $b years old."

# Default Values
# The main difference is that : = assigns a default value to the variable;
# whereas :- only provides a default value without modifying the variable.

name="Ravi"
echo "Your name is ${name:="Keerthi"}"
echo $name

#################################################################################################
# B. VARIABLES TYPES
#################################################################################################

# 1. Local Variables
# 2. Environment Variables
# 3. Shell Variables - $HOME → $PWD → $USER

# When retrieving a variable's value, the shell first checks whether it is defined.
# If it is not defined locally, it checks the environment variables.
# If the variable does not exist in either scope, no output is produced.

echo $AGE # If the variable exists in the environment variables list, its corresponding value will be printed.
AGE=18
echo $AGE # Expected Output: 18


#################################################################################################
# C. SPECIAL VARIABLES
#################################################################################################

# 1. $0 - Represents the name or path of the currently executing script.

# 2. $n - Represents the positional argument, where n is 1, 2, 3, ... 

# 3. $# - Represents the total number of positional arguments passed to the script.
#       Example: sh main.sh Keerthivasan 28  # Output: 2
#       Example: sh main.sh                  # Output: 0

# 4. $* and $@ - Represent all positional arguments passed to the script.

# 5. $? - Represents the exit status of the last executed command.
#       Example: echo $?
#       Output: 0 means the command executed successfully.
#       Any non-zero value generally indicates that the command encountered an error or failure.

# 6. $$ - Represents the process ID (PID) of the current shell.
#       When used inside a script, it represents the PID of the shell executing the script.

# 7. $! - Represents the process ID (PID) of the most recently executed background process.
#       Example: sh main.sh &
#       Use echo $! to display the PID of the background process.

echo $0

# You will need to give command-line arguments to see the output.
echo $1 $2 $3 
echo $# 
echo "Total arguments passed: " $* 
echo "Total arguments passed: " $@ 
echo $?
echo $$
echo $!


# "$@" → Preserves each argument separately, including spaces within arguments. (Preferred)
# "$*" → Combines all arguments into a single string, separated by the first character of IFS.

for args in "$@"
do
    echo $args
done

for args in "$*"
do
    echo $args
done