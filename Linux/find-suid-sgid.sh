#!/usr/bin/env bash
# SUID/SGID binaries on the box - check anything unfamiliar against
# https://gtfobins.github.io for a known escalation path.
find / -xdev \( -perm -4000 -o -perm -2000 \) -type f 2>/dev/null | sort
