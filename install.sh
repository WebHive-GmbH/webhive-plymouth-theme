#!/bin/bash

if [ $EUID -ne 0 ]; then
	echo ERROR: You must run this as root
	exit
fi

THEME='webhive'
INSTALLDIR=/usr/share/plymouth/themes
DISTRO=$(cat /proc/version)

printf "Copying '${THEME}' theme files..."
mkdir -p ${INSTALLDIR}/${THEME}
cp -fr $( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )/* ${INSTALLDIR}/${THEME}
printf " DONE\n"

if [ "$1" == "dev" ]; then
  exit
fi

#echo "DISTRO: $DISTRO"
if [[ "$DISTRO" =~ (debian|mint) ]]; then
	printf "Installing '${THEME}' theme..."
	update-alternatives --quiet --install ${INSTALLDIR}/default.plymouth default.plymouth ${INSTALLDIR}/${THEME}/${THEME}.plymouth 100

	printf "... DONE\n"

	printf "Selecting '${THEME}' theme..."
	update-alternatives --quiet --set default.plymouth ${INSTALLDIR}/${THEME}/${THEME}.plymouth
	printf ".... DONE\n"
elif [[ "$DISTRO" =~ (arch|cachyos|manjaro) ]]; then
	printf "Installing '${THEME}' theme..."
	plymouth-set-default-theme -R $THEME >/dev/null
	printf "... DONE\n"
else
	echo "Currently only DEBIAN or ARCH based distros are supported..."
	exit 1
fi

printf "Updating initramfs...\n"
update-initramfs -u >/dev/null
printf "DONE\n"
