#! /bin/bash

# 'return' keyword will not be used much in shell-scripting
# return exclusively will be used for printing the status code where it means that whether the script is successfully
# or not.
function checkGreatest(){
  if [ $1 -lt $2 ]
  then
      return $1
  else 
      return $2
  fi
}

checkGreatest 100 50
result=$?
echo $result

# Recommended Approach
function checkGreatest(){
  if [ $1 -lt $2 ]
  then
      echo $1
  else 
      echo $2
  fi
}

result=$(checkGreatest 100 50)
echo $result