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
### Install AgnostepManager
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS
DEST=/usr/local/bin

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
STR="Building and installing ${APP}"
subtitulo

pushd . >/dev/null
cd build/${REPO} || exit 1

################################
### Helper: AgnostepManager socket
### for xembeded Xterm
################################

clear
STR="Dependencies: Helper: AgnostepManager socket"
subtitulo
SOCKET=/usr/local/bin/agnomgr_socket
if [ ! -f ${SOCKET} ];then
    pushd . >/dev/null
    cd Helper || exit 1
    printf "Building...\n"
	 make clean
	 make || exit 1
	 ok "Done"

	 printf "Installing...\n"
	 sudo -E make install
	 ok "Done"
	 make clean

	 ok "All was done for AgnostepManager Socket Helper"
	 sleep 3
    popd >/dev/null
else
    ok "Already done."
fi

### SCRIPTS

STR="Dependencies: scripts";subtitulo

pushd . >/dev/null
cd SCRIPTS || exit 1
for SC in *.sh
do
chmod +x $SC
sudo cp --verbose $SC $DEST/
done
cp --force --update _Xresources $HOME/.Xresources
ok "Done";sleep 2
popd >/dev/null

### Main app

_build || exit 1
popd >/dev/null
stop

info "All was done for ${APPNAME}."
sleep 2
stop
