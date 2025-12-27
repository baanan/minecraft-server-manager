#!/bin/bash
scriptpath=$(realpath "$0")
rootfolder=$(dirname "$scriptpath")

if ! [ -z ${1+x} ]; then
	path=$1
elif [ -s .current ]; then
	path=$(cat $rootfolder/.current)
else
	echo "Usage: $0 {path}"
	exit 1
fi

screen -S $path -p 0 -X stuff "stop\n"
rm .current 2> /dev/null
