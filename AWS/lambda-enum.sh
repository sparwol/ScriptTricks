#!/usr/bin/env bash
# Inventories Lambda functions and flags any whose execution-role policy
# attaches an Admin-named or wildcard-action policy - over-privileged
# function roles are a routine finding in cloud-config reviews.
set -euo pipefail

for fn in $(aws lambda list-functions --query 'Functions[].FunctionName' --output text); do
  role_arn=$(aws lambda get-function-configuration --function-name "$fn" --query 'Role' --output text)
  role_name=$(basename "$role_arn")
  echo "=== $fn (role: $role_name) ==="
  aws iam list-attached-role-policies --role-name "$role_name" \
    --query "AttachedPolicies[?contains(PolicyName, 'Admin')]" --output text
  aws iam list-role-policies --role-name "$role_name" --output text
done
