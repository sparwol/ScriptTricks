#!/usr/bin/env bash
# Checks a list of candidate bucket names for public/anonymous read access.
# Usage: s3-bucket-check.sh buckets.txt
set -uo pipefail

while read -r bucket; do
  [ -z "$bucket" ] && continue
  code=$(curl -s -o /dev/null -w '%{http_code}' "https://${bucket}.s3.amazonaws.com/")
  echo "${bucket}: HTTP ${code}"
done < "$1"
