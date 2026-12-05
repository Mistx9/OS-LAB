#!/bin/bash
age=21
if [ $age -ge 18 ]
then
	echo "you are adult"
fi

marks=93
if [ $marks -ge 90 ]
then
	echo "grade A+"
elif [ $marks -ge 75 ]
then
	echo "grade B"
elif [ $marks -ge 60 ]
then
	echo "grade C"
elif [ $marks -ge 45 ]
then
	echo "grade D"
else
	echo "fail"
fi
