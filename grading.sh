#!/bin/bash

expected=$1
output=$2
deadline="2026-02-11 

while read key
do
	grade=0
	link="https://github.com/CSE2307SP26/${key}.git"
	git clone $link
	git checkout -b cipher
	condition=git checkout `git rev-list -n 1 --before="2026-02-11 12:00 UTC-6" gradingScript`
	if [[ condition ]] 
	then
		grade=0
	else
		if [[ "$(ls | grep "output.txt")" != "" ]]
		then
			if [[ "$(cat "output.txt")" == output ]]
			then
				grade=1
			fi
		fi
	fi
	echo "$key $grade"
done
