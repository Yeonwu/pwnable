#!/bin/sh
set -eu
mkdir -p /run/sshd /var/lib/passcode-ssh
cp /run/passcode.pub /etc/ssh/passcode.pub
key=/var/lib/passcode-ssh/host_ed25519
if [ ! -s "$key" ]; then
  ssh-keygen -q -t ed25519 -N '' -f "$key"
fi
/usr/sbin/sshd -e
exec setpriv --reuid=passcode_pwn --regid=passcode_pwn --init-groups \
  socat TCP-LISTEN:10004,reuseaddr,fork \
  'EXEC:/usr/bin/timeout -k 5 300 /home/passcode_pwn/passcode,pty,raw,echo=0,stderr'
