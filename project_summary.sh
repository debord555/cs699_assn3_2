#!/bin/bash

if [ ! $# -eq 1 ]; then
	echo "Usage: ./project_summary.sh directory"
	exit
fi

projectdir=$1

if [ ! -d "$projectdir" ]; then
	echo "Directory $projectdir does not exist!"
fi

echo "No. of files in $projectdir: $(ls "$projectdir" | wc -l)"

echo "Space occupied by $projectdir: $(du -hs "$projectdir" | awk '{print $1}')"

echo "Files sorted by modification time:"
ls -t "$projectdir" -l

echo "Analysis Completed"
