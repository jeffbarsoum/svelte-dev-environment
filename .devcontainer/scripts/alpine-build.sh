#!bin/sh
USERNAME=$1
UID=$2
GID=$3

apk update && apk add bash && apk add --no-cache git openssh shadow

addgroup --gid $GID $USERNAME

adduser \
--disabled-password \
--gecos "" \
--home "$(pwd)" \
--no-create-home \
--uid $UID \
--ingroup "$USERNAME" \
$USERNAME

addgroup $USERNAME node