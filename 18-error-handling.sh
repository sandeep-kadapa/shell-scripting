#!/bin/bash

# Error handling - Should detect error and respond appropriately

# Method 1 - using if condition

if ls /etc
then
    echo "Command Success"
else
    echo "Command Failed"
fi