#!/bin/bash

USER=$(id -u)
TIMESTAMP=$(date +%F-%M-%S)
SCRIPTNAME=$(echo $0 | cut -d '.' -f1)
LOGFILE=/tmp/logs/$SCRIPTNAME-$TIMESTAMP.log

VALIDATE () {
    if [ $1 -ne 0 ]
    then
        echo "$2 is Failure"
    else
        echo "$2 is Success"
    fi
}

if [ $USER -ne 0 ]
then
    echo "Please run this script with root access"
else
    echo "Script Running"
fi

dnf install mysql -y &>>$LOGFILE
VALIDATE $? "Installing Mysql"

dnf install git -y &>>$LOGFILE
VALIDATE $? "Installing Git"