#!/bin/bash

set -Eeuo pipefail

application="$1"

# Error Handling

trap 'status=$? ; echo "$BASH_COMMAND is failed at Line no $LINENO" ; status is $status ; exit "$status" ' ERR

if [ $# -eq 0 ]
then
    echo "Please pass the input"
    exit 1
else
    echo "Input validated $application"
fi

validate () {

    command -v $1

}

mkdir -p /tmp/$application

echo "$application directory created"

Validate "curl"
validate "unzip"

echo "All Validations Passed"