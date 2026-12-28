#!/bin/bash

set -Eeuo pipefail    # Bash strict mode with error handling

# Error handling

trap 'status=$? ; echo " $BASH_COMMAND fails at $LINENO , with exit status of $status " ' ERR

echo " Script Started "

# Application Configuration

app_name=Expense
dir_path="/tmp/$app_name-devops"
applog="/tmp/$dir_path/$app_name.log"

# Create app directory

mkdir -p /tmp/$app_name-devops

echo "App Directory Created"

# Create App Log

touch /tmp/$dir_path/$app_name.log

echo "Info: Application deployment started" &>> $applog

# Check Application logs

check_log () {

    echo " cat /$dir_path/$applog | grep -i error "

}

check_log

echo "Script Completed"