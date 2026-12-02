#!/usr/bin/env bash
# Checks whether a mainframe's FTP server accepts an anonymous login -
# still seen on older z/OS builds and a direct path to browsing datasets
# the FTP user has read access to.
# Usage: ftp-anonymous-check.sh <target>
set -uo pipefail
target="$1"

response=$(curl -s --connect-timeout 5 "ftp://anonymous:anonymous@${target}/" 2>&1)
if echo "$response" | grep -qiE '^d|^-'; then
  echo "Anonymous FTP login succeeded - directory listing returned:"
  echo "$response"
else
  echo "Anonymous FTP login failed or returned nothing listable."
fi
