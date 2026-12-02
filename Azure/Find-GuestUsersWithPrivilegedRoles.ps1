# Cross-references Azure AD guest (UserType = Guest) accounts against
# privileged directory role membership - external accounts with tenant-admin
# rights are a near-automatic finding worth flagging to the client.

$guests = Get-AzureADUser -All $true | Where-Object { $_.UserType -eq 'Guest' }

Get-AzureADDirectoryRole | ForEach-Object {
    $role = $_
    Get-AzureADDirectoryRoleMember -ObjectId $role.ObjectId |
        Where-Object { $guests.ObjectId -contains $_.ObjectId } |
        Select-Object @{N='Role';E={$role.DisplayName}}, DisplayName, UserPrincipalName
} | Export-Csv -NoTypeInformation -Path "$pwd\guest-users-privileged-roles.csv"

Write-Host "Wrote guest-users-privileged-roles.csv"
