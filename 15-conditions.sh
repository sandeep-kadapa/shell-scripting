#!/bin/bash

CPU=65
STATUS="stopped"
FILE="/tmp/app.log"

if [ $CPU -gt 80 ]
then
    echo "CPU $CPU % Critical"
elif [ $CPU -gt 60 ] && [ $CPU -lt 80 ]
then
    echo "CPU $CPU % Warning"
else
    echo "CPU Healthy"
fi

if [ $STATUS = "running" ]
then
    echo "Service running"
else
    echo "Service stopped"
fi

if [ -f $FILE ]
then
    echo "Log file exists"
else
    echo "Log file does not exist"
fi