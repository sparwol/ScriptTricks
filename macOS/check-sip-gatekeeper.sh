#!/usr/bin/env bash
# One-shot status check for the two controls that change the most about
# what's possible on a macOS box: System Integrity Protection and Gatekeeper.
echo "SIP:        $(csrutil status)"
echo "Gatekeeper: $(spctl --status 2>&1)"
