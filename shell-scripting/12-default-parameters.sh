
#! /bin/bash

function person(){
  echo "Name - ${1:-"Rick Stalker"}"
  echo "City - ${2:-"New York"}"
}

person "Lauren" "Colorado"