#!/usr/bin/env bash
# Local Docker host enum - what's running, what's privileged, what's
# mounting sensitive host paths. Run on a host you already have access to
# (SSH/shell), not remotely.
set -uo pipefail

echo "== docker info =="
docker info 2>/dev/null

echo "== running containers =="
docker ps --format '{{.ID}}\t{{.Image}}\t{{.Names}}'

echo "== privileged containers =="
for id in $(docker ps -q); do
  priv=$(docker inspect --format '{{.HostConfig.Privileged}}' "$id")
  [ "$priv" = "true" ] && echo "PRIVILEGED: $id ($(docker inspect --format '{{.Name}}' "$id"))"
done

echo "== containers with docker.sock mounted =="
for id in $(docker ps -q); do
  docker inspect --format '{{range .Mounts}}{{.Source}} {{end}}' "$id" | grep -q 'docker.sock' && \
    echo "SOCK-MOUNTED: $id ($(docker inspect --format '{{.Name}}' "$id"))"
done
