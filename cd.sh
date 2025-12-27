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

cd $rootfolder/worlds/$path
