# Lists Key Vaults in the current subscription and their access policies /
# RBAC assignments - overly broad "List + Get secrets" grants here are a
# common and high-impact finding. Needs Connect-AzAccount, Reader minimum.

Get-AzKeyVault | ForEach-Object {
    $vault = Get-AzKeyVault -VaultName $_.VaultName
    $vault.AccessPolicies | Select-Object @{N='VaultName';E={$vault.VaultName}}, DisplayName, PermissionsToSecrets, PermissionsToKeys, PermissionsToCertificates
} | Export-Csv -NoTypeInformation -Path "$pwd\keyvault-access-policies.csv"

Write-Host "Wrote keyvault-access-policies.csv"
