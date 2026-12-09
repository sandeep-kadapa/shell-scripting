#!/bin/bash

USER=$(id -u)
TIMESTAMP=$(date +%F-%H-%M)
SCRIPTNAME=$(echo $0 | cut -d '.' -f1)
LOGFILE=/tmp/logs/$SCRIPTNAME-$TIMESTAMP.log
R=$(/e[31m])
G=$(/e[32m])
N=$(/e[0m])

VALIDATE () {
    if [ $1 -ne 0 ]
    then
        echo -e "$2 is $R Failure $N"
        exit 1
    else
        echo -e "$2 is $G Success $N"
    fi
}

if [ $USER -ne 0 ]
then
    echo -e " $R Please run this script with root access $N"
    exit 1
else
    echo -e " $G Running Script $N"
fi

dnf install mysql -y &>>$LOGFILE
VALIDATE $? "Installing Mysql"

dnf install git -y &>>$LOGFILE
VALIDATE $? "Installing Git"