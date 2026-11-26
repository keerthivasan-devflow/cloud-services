#! /bin/bash

text1="Keerthivasan"
text2="Mani"
text3="I like cats but Cats are torturing than cats"

echo "${#text1}" # To check a string length
echo "${text1:0:6}" # To extract substring from the original string
echo "${text3/cats/dogs}" # To replace string for the first match
echo "${text3//cats/dogs}" # To replace string for all the matches
echo "${text1^^}" # To convert it to uppercase
echo "${text1,,}" # To convert it to lowercase


filename="dev_build_logs_process_report.txt"
echo "${filename#*_}"
echo "${filename##*_}"
echo "${filename%_*}"
echo "${filename%%_*}"

# Note: Use == and != inside [[ ]] to compare strings, and -z to check if a string is empty