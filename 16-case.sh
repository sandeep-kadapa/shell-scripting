#!/bin/bash

SERVICE="nginx"

read -p "Enter action: " action

case $action in
    
        start)
            echo "Starting Nginx service"
            ;;

        stop)
            echo "Stopping Nginx service"
            ;;

        restart)
            echo "Restarting Nginx service"
            ;;

        status)
            echo "Checking Nginx service status"
            ;;
    
        *)
            echo "Invalid action"
            ;;
esac