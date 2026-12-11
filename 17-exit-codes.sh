#!/bin/bash


echo "Starting installation"
STATUS=$(ls /etc)
EXIT_STATUS=$($STATUS | $?)

if [ $EXIT_STATUS -eq 0 ]
then
    echo "Command Success"
    Exit 0
else
    echo "Command Failed"
    Exit 1
fi
