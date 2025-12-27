#!/bin/bash
scriptpath=$(realpath "$0")
rootfolder=$(dirname "$scriptpath")

if ! [ -z ${1+x} ]; then
	path=$1
else
	echo "Usage: $0 {path}"
	exit 1
fi

cd $rootfolder/worlds/$path && screen -S $path -L -Logfile world/log.log ./run.sh && echo "$path" > $rootfolder/.current
