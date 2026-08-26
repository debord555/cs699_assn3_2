#!/bin/bash

if [ $# -eq 0 ]; then
	echo "Usage: ./find_dups.sh DIRECTORY"
	exit
fi

dirname=$1

if [ ! -d $dirname ]; then
	echo "Directory does not exist"
	exit
fi

find "$dirname" -type f -exec md5sum {} + | sort | uniq -D -w 32
