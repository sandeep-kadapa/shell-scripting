#!/bin/bash

set -Eeuo pipefail

# Error Handling

trap 'status=$? ; echo "$BASH_COMMAND is failed at Line no $LINENO" ; status is $status ; exit "$status" ' ERR

if [ $EUID -ne 0 ]
then
    echo "Run this script with Root"
    exit 1
else 
    echo "Script Running"
fi


if [ $# -eq 0 ]
then
    echo "Error: Please pass the input"
    exit 1
else
    application="$1"
    echo "Input validated $application"
fi


validate () {

    command -v "$1"

}

mkdir -p /tmp/$application

echo "$application directory created"

validate curl
validate unzip

echo "All Validations Passed"