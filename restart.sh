#!/bin/bash
scriptpath=$(realpath "$0")
rootfolder=$(dirname "$scriptpath")

if [ -s .current ]; then
	path=$(cat $rootfolder/.current)
else
	echo "No current server running :("
	exit 1
fi

screen -S $path -p 0 -X stuff "stop\n"
cd $rootfolder/worlds/$path && screen -S $path -L -Logfile world/log.log ./run.sh
