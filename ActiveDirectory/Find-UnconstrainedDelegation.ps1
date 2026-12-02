# Computers/users trusted for unconstrained delegation - high-value targets
# since a cached TGT can be lifted from them if you get code exec. Recon only.

Get-ADComputer -Filter {TrustedForDelegation -eq $true} -Properties TrustedForDelegation, OperatingSystem |
    Select-Object Name, OperatingSystem, DistinguishedName |
    Export-Csv -NoTypeInformation -Path "$pwd\unconstrained-delegation-computers.csv"

Get-ADUser -Filter {TrustedForDelegation -eq $true} -Properties TrustedForDelegation |
    Select-Object SamAccountName, DistinguishedName |
    Export-Csv -NoTypeInformation -Path "$pwd\unconstrained-delegation-users.csv"

Write-Host "Wrote unconstrained-delegation-computers.csv and unconstrained-delegation-users.csv"
