#!/bin/bash
echo "FILE UTILITY"

while true
do
	echo "enter filename (or type 'exit' to quit):"
	read file

	if [ "$file" = "exit" ]; then
		echo "Exiting Program..."
		break
	fi

	if [ -e "$file" ]; then
		echo "file or directory exists"

		if [ -f "$file" ]; then
			echo "it is a regular file"
		elif [ -d "$file" ]; then
			echo "it is a directory"
		fi

		if [ -r "$file" ]; then
			echo "it is readable: yes"
		else
			echo "it is readable: no"
		fi

		if [ -w "$file" ]; then
			echo "it is writable: yes"
		else
			echo "it is writable: no"
		fi
	else
		echo "file or directory does not exist"
	fi
done
