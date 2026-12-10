#!/bin/bash

USER=$(id -u)
TIMESTAMP=$(date +%F-%H-%M)
SCRIPTNAME=$(echo $0 | cut -d '-' -f 2,3)
LOGFILE=/tmp/logs/$SCRIPTNAME-$TIMESTAMP.log
R=$(echo -e "\e[31m")
G=$(echo -e "\e[32m")
Y=$(echo -e "\e[33m")
N=$(echo -e "\e[0m")

VALIDATE() {
    if [ $1 -ne 0 ]
    then
        echo "$2 is $R Failed $N"
        exit 1
    else
        echo "$2 is $G Succeed $N"
    fi
}


if [ $USER -ne 0 ]
then
    echo "Please run this script with sudo access"
    exit 1
else
    echo "Script Running"
fi

mkdir -p /tmp/logs

for i in "$@"
do
    dnf list installed $i
    if [ $? -eq 0 ]
    then
        echo "$i is installed..$Y Skipping $N" 
    else
        dnf install $i -y &>>$LOGFILE
        VALIDATE $? "Installing $i"
    fi
done