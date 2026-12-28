#!/bin/sh
set -eu

image="col"
container="col"

docker build -t "$image" .
docker rm -f "$container" >/dev/null 2>&1 || true
docker run -d \
  --name "$container" \
  --restart always \
  --privileged \
  --pids-limit 100 \
  --memory 128m \
  --cpus 1.0 \
  -p 127.0.0.1:10002:10002 \
  "$image"

printf 'running: socat STDIO,raw,echo=0,opost,onlcr TCP:127.0.0.1:10002\n'
