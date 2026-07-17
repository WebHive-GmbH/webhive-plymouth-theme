#!/bin/bash

if [ $EUID -ne 0 ]; then
	echo ERROR: You must run this as root
	exit
fi

# just copy the latest files instead of a full install (for development purposes)
${BASH_SOURCE%/*}/install.sh dev

plymouthd --debug
plymouth --show-splash
sleep ${1:-3}
plymouth quit
