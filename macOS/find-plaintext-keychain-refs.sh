#!/usr/bin/env bash
# Greps common app-config/plist locations for inline password-looking
# strings instead of a proper Keychain reference - a frequent "dev left it
# in config" finding on macOS workstations.
set -uo pipefail

locations=(
  "$HOME/Library/Preferences"
  "$HOME/Library/Application Support"
  "$HOME/.ssh"
  "$HOME/.aws"
  "$HOME/.config"
)

for loc in "${locations[@]}"; do
  [ -d "$loc" ] || continue
  grep -RIl -E '(password|passwd|secret|api[_-]?key)\s*[:=]\s*["\x27]?[^"\x27[:space:]]{4,}' "$loc" 2>/dev/null
done
