#!/bin/bash

filesdir=$1
searchstr=$2

# Check if both arguments are provided
if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Error: Both directory path and search string must be specified."
    exit 1
fi

# Check if filesdir is a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory."
    exit 1
fi

# Count the number of files (regular files) recursively
file_count=$(find "$filesdir" -type f | wc -l)

# Count the number of matching lines across all files
# Using grep -r --no-filename to search recursively without filenames
# If no matches, grep returns exit code 1, so handle that gracefully
matching_lines=$(grep -r --no-filename -F "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $file_count and the number of matching lines are $matching_lines"
exit 0
