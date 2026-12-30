#!/bin/bash
set -eu

host_key=/var/lib/bof-ssh/host_ed25519
if [[ ! -f "$host_key" ]]; then
  ssh-keygen -q -t ed25519 -N '' -f "$host_key"
fi
printf 'bof_pwn:%s\n' "$BOF_PASSWORD_HASH" | chpasswd -e
unset BOF_PASSWORD_HASH

/usr/sbin/sshd -D -e -h "$host_key" \
  -o AllowUsers=bof_pwn -o AuthenticationMethods=password \
  -o PasswordAuthentication=yes -o PubkeyAuthentication=no \
  -o DisableForwarding=yes &
setpriv --reuid=bof_pwn --regid=bof_pwn --init-groups \
  socat TCP-LISTEN:10003,reuseaddr,fork \
  'EXEC:/usr/bin/timeout -k 5 300 /home/bof_pwn/bof,pty,stderr,setsid,sigint,sane,echo=0' &
wait -n
