# Quick Azure AD / Entra tenant enum - users, guests, directory-role members.
# Needs: Connect-AzureAD (or Connect-MgGraph) with at least Directory.Read.All.

Get-AzureADUser -All $true |
    Select-Object DisplayName, UserPrincipalName, UserType, AccountEnabled |
    Export-Csv -NoTypeInformation -Path "$pwd\azuread-users.csv"

Get-AzureADDirectoryRole | ForEach-Object {
    $role = $_
    Get-AzureADDirectoryRoleMember -ObjectId $role.ObjectId |
        Select-Object @{N='Role';E={$role.DisplayName}}, DisplayName, UserPrincipalName
} | Export-Csv -NoTypeInformation -Path "$pwd\azuread-privileged-roles.csv"

Write-Host "Wrote azuread-users.csv and azuread-privileged-roles.csv"
