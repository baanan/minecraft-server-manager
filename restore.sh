#!/bin/bash
scriptpath=$(realpath "$0")
rootfolder=$(dirname "$scriptpath")

if ! [ -z ${1+x} ]; then
	path=$1
elif [ -s .current ]; then
	path=$(cat $rootfolder/.current)
else
	echo "Usage: $0 {path} {backup}"
	exit 1
fi

if ! [ -z ${2+x} ]; then
	backup=$2
else
	echo "Usage: $0 {path} {backup}"
	exit 1
fi

mkdir $rootfolder/backups/restore
pushd $rootfolder/backups/restore

rm -r $rootfolder/backups/restore/*
tar -zxf ../$path/$backup

rm -rf $rootfolder/worlds/$path/world-old
mv $rootfolder/worlds/$path/world $rootfolder/worlds/$path/world-old
cp -r $rootfolder/backups/restore/$rootfolder/worlds/$path/world $rootfolder/worlds/$path

popd
