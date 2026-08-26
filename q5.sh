#!/bin/bash

small=104857600
medium=1073741824

count_files() {
    local num_files=0
    for thing in "$1"/*; do
        if [ ! -e "$thing" ]; then
            continue
        fi
        if [ -f "$thing" ]; then
            ((num_files += 1))
        elif [[ -d "$thing" && ! -L "$thing" ]]; then
            ((num_files += $(count_files "$thing")))
        fi
    done
    echo $num_files
}

if [ $# -eq 0 ]; then
    echo "Usage: ./q5.sh dir1 [dir2 ... dirN]"
fi

for dir in $@; do
    if [[ -e "$dir" && -d "$dir" ]]; then
        echo "$dir: EXISTS"
        echo "No. of files (recursive): $(count_files $dir)"
        foldersize=$(du --summarize --bytes "$dir" | awk '{print $1}')
        if [ $foldersize -lt $small ]; then
            word=small
        elif [ $foldersize -lt $medium ]; then
            word=medium
        else
            word=large
        fi
        echo "Folder size: $(du -s -h $dir | awk '{print $1}')"
    else
        echo "$dir: DOES NOT EXIST"
    fi
    echo
done