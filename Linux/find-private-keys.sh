#!/usr/bin/env bash
# Hunts common locations for unencrypted SSH/other private keys left on disk.
# Only prints the first line of each hit (enough to see "ENCRYPTED" or not)
# rather than dumping key material.
find / -xdev -type f \( -name 'id_rsa' -o -name 'id_ed25519' -o -name 'id_ecdsa' -o -name '*.pem' -o -name '*.ppk' \) 2>/dev/null |
  while read -r key; do
    echo "=== $key ==="
    head -n 1 "$key" 2>/dev/null
  done
