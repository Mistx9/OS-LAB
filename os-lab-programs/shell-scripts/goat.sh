#!/bin/bash
read -p "enter 1st no.: " a
b=54
c=15

if [ $a -ge $b ] && [ $a -ge $c ]
then
	echo "$a is greatest"
elif [ $b -ge $a ] && [ $b -ge $c ]
then
	echo "$b is greatest"
else
	echo "$c is greatest"
fi
