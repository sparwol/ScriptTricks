#!/usr/bin/env bash
# Tries a short list of common SNMP community strings against a target and
# dumps the system/interface tree for anything that answers. Only touches
# the targets you list - never assume "public"/"private" are safe to guess
# on a client network without it being in scope.
# Usage: snmp-enum.sh <target> [community1 community2 ...]
set -uo pipefail

target="$1"; shift
communities=("$@")
[ ${#communities[@]} -eq 0 ] && communities=(public private)

for community in "${communities[@]}"; do
  echo "== trying community: $community =="
  if snmpget -v2c -c "$community" -t 2 -r 1 "$target" 1.3.6.1.2.1.1.1.0 >/dev/null 2>&1; then
    echo "SUCCESS with '$community' - dumping sysDescr + interfaces:"
    snmpwalk -v2c -c "$community" "$target" 1.3.6.1.2.1.1
    snmpwalk -v2c -c "$community" "$target" 1.3.6.1.2.1.2.2.1.2
  else
    echo "no response"
  fi
done
