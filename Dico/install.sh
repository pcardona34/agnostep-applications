#!/bin/bash

####################################################
### AGNoStep gnustep-recommended
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Install Dico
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

### Default CSS for Surf
STR="Default Style Sheet";subtitulo
SRC_CSS=CONF/surf_default.css
DIR_DEST=$HOME/.surf/styles
if [ ! -d $DIR_DEST ];then
     mkdir -p $DIR_DEST
fi
if [ -f ${DIR_DEST}/default.css ];then
    ok "Already done"
else
    cp --verbose --update ${SRC_CSS} ${DIR_DEST}/default.css
    ok "Done"
fi
sleep 2

clear
STR="Building and installing ${APP}"
subtitulo

pushd . >/dev/null
cd build/${REPO} || exit 1

################################
### Helper: Dico socket
### for xembeded Surf
################################
STR="Dependencies: Helper: Dico socket"
subtitulo

SOCKET=/usr/local/bin/dico_socket
if  [ ! -f ${SOCKET} ];then
    pushd
    cd Helper || exit 1
    make clean
    make
    sudo make install
    popd
    ok "Done"
else
	ok "Already done."
fi
sleep 2

_build || exit 1
popd >/dev/null
stop

printf "Updating Services. Wait...\n"
make_services
ok "Done"

info "All was done for ${APPNAME}."
sleep 2
stop
