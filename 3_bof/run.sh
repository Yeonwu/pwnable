#!/bin/sh
set -eu

image="bof"
container="bof"
password=$(openssl rand -hex 6)
password_hash=$(printf '%s\n' "$password" | openssl passwd -6 -stdin)

docker build -t "$image" .
docker rm -f "$container" >/dev/null 2>&1 || true
docker run -d \
  --name "$container" \
  --restart always \
  --cap-drop ALL \
  --cap-add SETUID --cap-add SETGID --cap-add SYS_CHROOT --cap-add CHOWN --cap-add AUDIT_WRITE \
  -e "BOF_PASSWORD_HASH=$password_hash" \
  -v bof-ssh-host:/var/lib/bof-ssh \
  --security-opt no-new-privileges \
  --pids-limit 100 \
  --memory 256m \
  --cpus 1.0 \
  -p 127.0.0.1:10003:10003 \
  -p 127.0.0.1:2222:22 \
  "$image"

printf 'running: nc 127.0.0.1 10003\n'
printf 'ssh -p 2222 bof_pwn@127.0.0.1\n'
printf 'SSH password: %s\n' "$password"
