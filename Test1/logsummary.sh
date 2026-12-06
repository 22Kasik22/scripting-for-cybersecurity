#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "Error" 
	exit 1
fi

file="$1"

if [ ! -f "$file" ]; then 
	echo "Error: file not found" 
	exit 2
fi

if [ ! -s "$file" ]; then 
	echo "Error: empty file" 
	exit 3
fi

line=$( wc -l < "$file" )
failed=$(grep -c "Failed password" "$file" )
accepted=$(grep -c "Accepted password" "$file" )
first=$(head -1 "$file" | cut -d ' ' -f 1-3)
last=$(tail -1 "$file" | cut -d ' ' -f 1-3)

echo "File: $file"
echo "Number: $line"
echo "Failed password: $failed"
echo "Accepted password: $accepted"
echo "First: $first"
echo "last: $last"

exit 0
