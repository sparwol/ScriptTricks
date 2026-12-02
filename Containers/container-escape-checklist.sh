#!/usr/bin/env bash
# Run from inside a container you've landed in - the standard escape-check
# list: are we actually containerized, what capabilities do we have, is a
# host path mounted in, is the cgroup release_agent writable.
set -uo pipefail

echo "== containerized? =="
[ -f /.dockerenv ] && echo "yes (.dockerenv present)" || echo "no .dockerenv - check /proc/1/cgroup manually"
grep -qa docker /proc/1/cgroup 2>/dev/null && echo "cgroup confirms docker"

echo "== capabilities =="
capsh --print 2>/dev/null || cat /proc/self/status | grep Cap

echo "== mounts =="
mount | grep -vE '^(proc|sysfs|cgroup|tmpfs|devpts|mqueue|shm) '

echo "== cgroup release_agent writable? (classic escape if SYS_ADMIN + writable) =="
find / -name release_agent 2>/dev/null -writable

echo "== docker.sock reachable from inside? =="
[ -S /var/run/docker.sock ] && echo "docker.sock present - check if writable: $([ -w /var/run/docker.sock ] && echo yes || echo no)"
