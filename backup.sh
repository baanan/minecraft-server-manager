#!/bin/bash
scriptpath=$(realpath "$0")
rootfolder=$(dirname "$scriptpath")

if ! [ -z ${1+x} ]; then
	path=$1
elif [ -s .current ]; then
	path=$(cat .current)
else
	echo "Usage: $0 {path}"
	exit 1
fi

$rootfolder/lib/minecraft-backup/backup.sh -c -i $rootfolder/worlds/$path/world -o $rootfolder/backups/$path -s $path
