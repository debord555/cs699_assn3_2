#!/bin/bash

echo "######## 10 LARGEST DIRECTORIES IN HOME ########"
find ~ -maxdepth 1 -mindepth 1 -type d -exec du -s -h {} \; | sort -r -h | head -n 10

