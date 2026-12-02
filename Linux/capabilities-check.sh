#!/usr/bin/env bash
# Lists binaries with Linux capabilities set (getcap) - cap_setuid,
# cap_dac_override, etc. on an unusual binary are a privesc path just like
# SUID, but get missed far more often. Cross-check hits against
# https://gtfobins.github.io (their capabilities column covers this).
getcap -r / 2>/dev/null
