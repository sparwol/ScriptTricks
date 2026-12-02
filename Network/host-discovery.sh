#!/usr/bin/env bash
# Lightweight live-host sweep for a CIDR, before committing to a full port scan.
# Usage: host-discovery.sh 10.0.0.0/24
nmap -sn -oG - "$1" | awk '/Up$/{print $2}'
