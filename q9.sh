#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: ./q9.sh <process-name>"
    exit
fi

pname=$1
pid=$(pgrep $pname | head -n 1)

if [ -z $pid ]; then
    echo "Process $pname not found"
    exit
fi

echo "Process Name: $pname"
echo "Process ID (PID): $pid"
echo "CPU Usage (%): $(ps -p $pid -o %cpu | tail -n 1)"
echo "Memory Usage: $(ps -p $pid -o rss | tail -n 1) KiB"
