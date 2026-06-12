#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: two arguments are required: <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory on the filesystem"
    exit 1
fi

num_files=$(find "$filesdir" -type f | wc -l)
num_matching=$(grep -r -h -F -- "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are ${num_files} and the number of matching lines are ${num_matching}"
exit 0
