#!/bin/sh
USERNAME=$1
shift

SSH_GIT_ALIAS=$1
shift

SSH_GIT_HOSTNAME=$1
shift

SSH_IDENTITIES_ONLY=$1
shift

SSH_STRICT_HOST_KEY_CHECKING=$1
shift


_SSH_PATH=''
if [ "$USERNAME" = "root" ]; then
  _SSH_PATH="/root/.ssh" ;
else
  _SSH_PATH="/home/$USERNAME/.ssh" ;
fi

mkdir -p -m 0700 "$_SSH_PATH"  \
  && touch "$_SSH_PATH"/config  \
  && ln -s /run/secrets/user_ssh_key "$_SSH_PATH"/user_ssh_key  \
  && chown -R $USERNAME:$USERNAME $_SSH_PATH  \
  && chmod -R 644 $_SSH_PATH ;

echo "Host ${SSH_GIT_ALIAS}" >> $_SSH_PATH/config  \
  && echo "  Hostname ${SSH_GIT_HOSTNAME}" >> $_SSH_PATH/config \
  && echo "  User git" >> $_SSH_PATH/config  \
  && echo "  IdentityFile $_SSH_PATH/user_ssh_key" >> $_SSH_PATH/config  \
  && echo "  IdentitiesOnly ${SSH_IDENTITIES_ONLY}" >> $_SSH_PATH/config  \
  && echo "  StrictHostKeyChecking ${SSH_STRICT_HOST_KEY_CHECKING}" >> $_SSH_PATH/config ;