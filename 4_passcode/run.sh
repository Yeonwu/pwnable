#!/bin/sh
set -eu

image="passcode"
container="passcode"

pubkey=${SSH_PUBLIC_KEY:-"$HOME/.ssh/id_ed25519.pub"}
ssh-keygen -lf "$pubkey" >/dev/null

docker build -t "$image" .
docker rm -f "$container" >/dev/null 2>&1 || true
docker run -d \
  --name "$container" \
  --restart always \
  --cap-drop ALL \
  --cap-add SETUID --cap-add SETGID --cap-add SYS_CHROOT --cap-add CHOWN --cap-add AUDIT_WRITE \
  --mount "type=bind,src=$pubkey,dst=/run/passcode.pub,readonly" \
  --mount type=volume,src=passcode-ssh,dst=/var/lib/passcode-ssh \
  -p 127.0.0.1:2224:2224 \
  --security-opt no-new-privileges \
  --pids-limit 512 \
  --memory 512m \
  --cpus 1.0 \
  -p 127.0.0.1:10004:10004 \
  "$image"

printf 'running: nc 127.0.0.1 10004\n'
printf 'SSH: ssh -p 2224 passcode_pwn@127.0.0.1\n'
