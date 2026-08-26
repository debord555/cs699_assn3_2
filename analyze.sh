#!/bin/bash

if [ ! -f "students.csv" ]; then
	echo "Error: students.csv does not exist."
	exit
fi

echo "Total number of lines: "
cat students.csv | wc -l

echo "Number of students belonging to CSE department: "
cat students.csv | grep CSE | wc -l

echo "Number of students belonging to EE department: "
cat students.csv | grep EE | wc -l

echo "Analysis Completed"
