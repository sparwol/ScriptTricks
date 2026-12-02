# Flags Owner/Contributor role assignments scoped at the subscription root -
# usually over-privileged and a reliable finding worth calling out in the report.
# Needs: Connect-AzAccount, Reader on the subscription at minimum.

Get-AzRoleAssignment |
    Where-Object { $_.RoleDefinitionName -in @('Owner', 'Contributor') -and $_.Scope -match '/subscriptions/[^/]+$' } |
    Select-Object DisplayName, SignInName, RoleDefinitionName, Scope |
    Export-Csv -NoTypeInformation -Path "$pwd\azure-overprivileged-roles.csv"

Write-Host "Wrote azure-overprivileged-roles.csv"
