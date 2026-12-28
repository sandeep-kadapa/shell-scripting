#!/bin/bash

set -Eeuo pipefail    # Bash strict mode with error handling

# Error handling

trap 'status=$? ; echo " $R $BASH_COMMAND fails at $LINENO , with exit status of $status $N " ' ERR

echo " Script Started "

# Application Configuration

app_name=Expense
dir_path="/tmp/$app_name-devops"
applog="/$dir_path/$app_name.log"
R=$(echo -e "\e[31m")
G=$(echo -e "\e[32m")
Y=$(echo -e "\e[33m")
N=$(echo -e "\e[0")

# Create app directory

mkdir -p /tmp/$app_name-devops

echo "App Directory Created"

# Create App Log

touch /$dir_path/$app_name.log

echo "Info: Application deployment started" &>> $applog

# Check Application logs

check_log () {

    cat $applog | grep -i error

}

check_log

echo "Script Completed"