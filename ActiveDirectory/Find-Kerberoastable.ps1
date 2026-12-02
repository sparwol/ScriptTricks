# Enumerates accounts with an SPN set (Kerberoastable) and reports stale/weak
# candidates (PasswordLastSet, password-never-expires, admin group membership).
# Recon only - does not request tickets. Pair with Rubeus `kerberoast` or
# Impacket GetUserSPNs.py to actually pull + crack hashes once targets are picked.

Get-ADUser -Filter {ServicePrincipalName -like "*"} -Properties ServicePrincipalName, PasswordLastSet, PasswordNeverExpires, MemberOf, Enabled |
    Where-Object { $_.Enabled -and $_.SamAccountName -ne "krbtgt" } |
    Select-Object SamAccountName,
                  @{N='SPN';E={$_.ServicePrincipalName -join '; '}},
                  PasswordLastSet,
                  PasswordNeverExpires,
                  @{N='IsAdmin';E={ ($_.MemberOf -match 'Admins') -as [bool] }} |
    Sort-Object PasswordLastSet |
    Export-Csv -NoTypeInformation -Path "$pwd\kerberoastable-accounts.csv"

Write-Host "Wrote kerberoastable-accounts.csv - prioritize oldest PasswordLastSet + IsAdmin=True."
