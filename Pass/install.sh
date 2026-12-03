#!/bin/bash

####################################################
### AGNoStep agnostep-applications
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Install Pass
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

################################
### You must be superuser to install
sudo -v

### Dependencies
#################################
. ./DEPS.ini
if [ "$RENAISSANCE" == "YES" ];then
    check_renaissance
fi

if [ -n "${DEBS}" ];then
    install_deps ${DEBS}
fi

sleep 2;clear

### Build and Install the GNUstep app
clear

echo -e "\nDebug status: $DEBUG"
sleep 1

STR="Purge old release";
subtitulo

pushd . >/dev/null
remove_ifx_app ${APPNAME}
popd >/dev/null
stop

sleep 2
clear

pushd . >/dev/null
cd build/${REPO} || exit 1

### Helpers
STR="Helpers for  Pass";subtitulo

pushd . >/dev/null
cd Helpers || exit 1
for HELPER in NEW PASS
do
	printf "\n${HELPER} Helper\n"
	cd $HELPER || exit 1
	make clean
	make
	sudo make install
	cd ..
	ok "Done"
done
popd >/dev/null


### Main app
STR="Building and installing ${APPNAME}"
subtitulo

_build || exit 1
popd >/dev/null
stop

info "All was done for ${APPNAME}."
sleep 2
stop
