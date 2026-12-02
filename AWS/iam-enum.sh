#!/usr/bin/env bash
# Quick IAM inventory under the current aws cli credentials - who/what you
# can see is itself useful signal about the account's privilege boundary.
set -euo pipefail

echo "== caller identity =="
aws sts get-caller-identity

echo "== users =="
aws iam list-users --query 'Users[].UserName' --output table

echo "== roles =="
aws iam list-roles --query 'Roles[].RoleName' --output table

echo "== users with an Admin-named policy attached =="
for user in $(aws iam list-users --query 'Users[].UserName' --output text); do
  aws iam list-attached-user-policies --user-name "$user" \
    --query "AttachedPolicies[?contains(PolicyName, 'Admin')].{User: '$user', Policy: PolicyName}" \
    --output text
done
