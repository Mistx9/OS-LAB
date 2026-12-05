#!/bin/bash
while true
do
	echo "=====MENU====="
	echo "1. check a file"
	echo "2. list files"
	echo "3. display current directory"
	echo "4. delete a file"
	echo "5. rename a file"
	echo "6. exit"

	echo "enter your choice:"
	read choice

	case "$choice" in
		1)
		echo "enter filename:"
		read file
		if [ -e "$file" ]; then
			echo "file or directory exists"
		else
			echo "file or directory does not exist"
		fi
		;;

		2)
		echo "here are the files:"
		ls -l
		;;

		3)
		echo "this is the current directory:"
		pwd
		;;

		4)
		echo "enter a filename to delete:"
		read file1
		if [ -e "$file1" ]; then
			rm "$file1"
			echo "file deleted"
		else
			echo "file or directory does not exist"
		fi
		;;

		5)
		echo "enter the current filename:"
		read file2
		if [ -e "$file2" ]; then
			echo "enter the new filename:"
			read newname
			mv "$file2" "$newname"
			echo "file renamed"
		else
			echo "file or directory does not exist"
		fi
		;;

		6)
		echo "exiting program"
		break
		;;

		*)
		echo "invalid choice"
		;;
	esac
done

exit 0
