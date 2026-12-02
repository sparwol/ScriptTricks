# Containers

Docker-specific enumeration and escape checks. See `../Kubernetes/` for the
orchestration-layer equivalent.

- `docker-enum.sh` - dumps `docker info`/`ps`/`images` and flags containers
  run with `--privileged` or a mounted `/var/run/docker.sock`.
- `find-exposed-docker-api.sh` - scans a target/range for an unauthenticated
  Docker Engine API exposed on 2375/2376 - full remote container control if
  found.
- `container-escape-checklist.sh` - runs the standard from-inside-a-container
  checks (capabilities, mounted host paths, cgroup release_agent writability).
