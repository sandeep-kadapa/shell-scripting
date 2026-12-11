#!/bin/bash


echo "Starting installation"

ls /etc

STATUS=$?

if [ $STATUS -eq 0 ]
then
    echo "Command Success"
    exit 0
else
    echo "Command Failed"
    exit 1
fi
