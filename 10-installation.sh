#!/bin/bash

#Variables

USER=$(id -u)
TIMESTAMP=$(date +%F-%H-%M)
SCRIPTNAME=$(echo $0 | cut -d '.' -f1)
LOGFILE=/tmp/logs/$SCRIPTNAME-$TIMESTAMP.log

if [ $USER -ne 0 ]
then
    echo "Please run this script with root access"
    exit 1
else
    echo "Running Script"
fi

dnf install mysql -y &>>$LOGFILE
if [ $? -eq 0 ]
then
    echo "Mysql Installation Success"
else
    echo "Mysql installation Failure"
fi