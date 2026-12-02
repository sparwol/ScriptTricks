#!/usr/bin/env bash
# Puts the given adapter into monitor mode and kills the usual interfering
# processes first (airmon-ng check kill equivalent).
# Usage: enable-monitor-mode.sh wlan0
set -euo pipefail
iface="$1"

sudo airmon-ng check kill
sudo airmon-ng start "$iface"
echo "Monitor-mode interface should now be ${iface}mon (check: iwconfig)"
