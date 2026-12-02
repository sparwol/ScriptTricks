#!/usr/bin/env bash
# Lists EBS snapshots and AMIs owned by the current account that are public
# - a surprisingly common way for a whole disk image (secrets, source, etc.)
# to end up world-readable.
set -euo pipefail

echo "== public EBS snapshots =="
aws ec2 describe-snapshots --owner-ids self \
  --query "Snapshots[?contains([to_string(CreateVolumePermissions)], 'all')]" --output table 2>/dev/null || true
aws ec2 describe-snapshots --owner-ids self --query 'Snapshots[].SnapshotId' --output text | tr '\t' '\n' | while read -r snap; do
  perms=$(aws ec2 describe-snapshot-attribute --snapshot-id "$snap" --attribute createVolumePermission --query 'CreateVolumePermissions' --output text)
  [[ "$perms" == *"all"* ]] && echo "PUBLIC: $snap"
done

echo "== public AMIs =="
aws ec2 describe-images --owners self --query 'Images[?Public==`true`].{ID:ImageId,Name:Name}' --output table
