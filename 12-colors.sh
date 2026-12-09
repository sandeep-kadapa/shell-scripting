#!/bin/bash

USER=$(id -u)
TIMESTAMP=$(date +%F-%H-%M)
SCRIPTNAME=$(echo $0 | cut -d '.' -f1)
LOGFILE=/tmp/logs/$SCRIPTNAME-$TIMESTAMP.log
R=$(echo -e "\e[31m")
G=$(echo -e "\e[32m")
N=$(echo -e "\e[0m")

VALIDATE () {
    if [ $1 -ne 0 ]
    then
        echo "$2 is $R Failure $N"
        exit 1
    else
        echo "$2 is $G Success $N"
    fi
}

if [ $USER -ne 0 ]
then
    echo " $R Please run this script with root access $N"
    exit 1
else
    echo " $G Running Script $N"
fi

dnf install mysql -y &>>$LOGFILE
VALIDATE $? "Installing Mysql"

dnf install git -y &>>$LOGFILE
VALIDATE $? "Installing Git"

dnf install dockerr -y &>>$LOGFILE
VALIDATE $? "Installing Docker"