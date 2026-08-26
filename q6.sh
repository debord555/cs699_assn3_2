#!/bin/bash

name=debasish
echo $name
echo "Current date and time: $(date)"
echo "Current logged-in user: $(whoami)"
echo "Hostname: $HOSTNAME"
echo "Current working directory: $(pwd)"
echo "Available disk space: $(findmnt -n -o AVAIL /)"
echo "Available memory: $(free -h | grep Mem | awk '{print $7}')"
echo "System uptime: $(uptime -p)"
