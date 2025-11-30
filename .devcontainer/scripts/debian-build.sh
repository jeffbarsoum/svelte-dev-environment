#!bin/sh
USERNAME=$1
UID=$2
GID=$3

groupadd --gid $GID $USERNAME \ 
    && useradd -ms /bin/bash -u $UID -g $GID $USERNAME  \
    && usermod -a -G node $USERNAME ; \