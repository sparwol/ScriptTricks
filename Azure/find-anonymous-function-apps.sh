#!/usr/bin/env bash
# Lists Function Apps in the current az cli subscription and flags any HTTP
# trigger whose authLevel is "anonymous" - unauthenticated serverless
# endpoints are an easy miss during a manual cloud-config review.
set -euo pipefail

for app in $(az functionapp list --query '[].name' -o tsv); do
  rg=$(az functionapp list --query "[?name=='$app'].resourceGroup" -o tsv)
  az functionapp function list --name "$app" --resource-group "$rg" \
    --query "[?config.bindings[?type=='httpTrigger' && authLevel=='anonymous']].{app:'$app', function:name}" \
    -o tsv 2>/dev/null
done
