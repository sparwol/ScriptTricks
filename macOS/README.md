# macOS

Local enumeration/privesc-check scripts for macOS endpoints, plus a couple
of LOLBAS-equivalent notes for the Apple side (the main `LOLBAS/` folder is
Windows-only).

- `macos-local-enum.sh` - identity, SIP/Gatekeeper/FileVault status, launch
  agents/daemons, installed profiles, sudoers rights, all to one file.
- `find-plaintext-keychain-refs.sh` - greps common plist/config locations
  for inline passwords instead of a proper Keychain reference (a frequent
  dev-left-it-in-config finding).
- `check-sip-gatekeeper.sh` - quick one-liner status check for System
  Integrity Protection and Gatekeeper - both being off changes a lot about
  what's possible on the box.
- `launch-agent-persistence-check.sh` - lists non-Apple LaunchAgents/
  LaunchDaemons and their binary's code-signature status - a common
  persistence spot worth flagging during a workstation assessment.
