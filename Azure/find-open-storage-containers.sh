#!/usr/bin/env bash
# Enumerates storage accounts visible to the current `az` cli login and flags
# containers with public (anonymous) access - a common and very reportable
# misconfiguration. Needs: az cli logged in, Storage Account Key Operator
# (or equivalent) on the accounts you want checked.
set -euo pipefail

for acct in $(az storage account list --query '[].name' -o tsv); do
  key=$(az storage account keys list --account-name "$acct" --query '[0].value' -o tsv 2>/dev/null) || continue
  az storage container list --account-name "$acct" --account-key "$key" \
      --query "[?properties.publicAccess!=null].{account:'$acct', container:name, access:properties.publicAccess}" \
      -o tsv 2>/dev/null
done
