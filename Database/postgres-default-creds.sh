#!/usr/bin/env bash
# Tries a short list of common default PostgreSQL creds against a target.
# Usage: postgres-default-creds.sh <host> [port]
set -uo pipefail
host="$1"; port="${2:-5432}"

pairs=(
  "postgres:postgres"
  "postgres:password"
  "postgres:"
  "admin:admin"
)

for pair in "${pairs[@]}"; do
  user="${pair%%:*}"; pass="${pair#*:}"
  if PGPASSWORD="$pass" psql -h "$host" -p "$port" -U "$user" -d postgres -c 'select 1;' >/dev/null 2>&1; then
    echo "SUCCESS: $user:$pass"
  fi
done
