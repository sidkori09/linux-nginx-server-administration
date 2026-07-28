#!/bin/bash

ACTION=$1

case "$ACTION" in
    start)
        echo "Starting Nginx..."
        systemctl start nginx
        ;;
    stop)
        echo "Stopping Nginx..."
        systemctl stop nginx
        ;;
    restart)
        echo "Restarting Nginx..."
        systemctl restart nginx
        ;;
    status)
        systemctl status nginx
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status}"
        exit 1
        ;;
esac
