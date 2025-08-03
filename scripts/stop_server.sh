#!/bin/bash
# Stop the API server
if [ -f /var/run/api.pid ]; then
    kill $(cat /var/run/api.pid)
    rm /var/run/api.pid
fi

# Stop nginx
systemctl stop nginx