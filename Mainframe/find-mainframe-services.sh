#!/usr/bin/env bash
# Sweeps a target/range for the standard mainframe-adjacent service ports:
# TN3270/TN3270S, FTP, and z/OSMF's web console.
# Usage: find-mainframe-services.sh <target-or-cidr>
set -uo pipefail
target="$1"

nmap -Pn -T4 -p 21,23,992,8443 --open -oA "mainframe-services-$(echo "$target" | tr '/.' '_')" "$target"
