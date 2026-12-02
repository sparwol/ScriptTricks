#!/usr/bin/env bash
# Checks local NFS exports (/etc/exports) for no_root_squash - lets a
# remote root user write files on the share that keep root ownership, which
# is a straightforward cross-host privesc if another host can mount it.
if [ -f /etc/exports ]; then
  grep -v '^\s*#' /etc/exports | grep -i 'no_root_squash' || echo "No no_root_squash exports found in /etc/exports."
else
  echo "/etc/exports not present - not an NFS server, or exports managed elsewhere."
fi
