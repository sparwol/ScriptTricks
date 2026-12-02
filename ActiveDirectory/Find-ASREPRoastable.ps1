# Accounts with "Do not require Kerberos preauthentication" set - AS-REP
# roastable. Recon only. Feed the SamAccountNames into Rubeus `asreproast`
# or Impacket GetNPUsers.py to actually pull hashes for offline cracking.

Get-ADUser -Filter {DoesNotRequirePreAuth -eq $true} -Properties DoesNotRequirePreAuth, PasswordLastSet, Enabled |
    Where-Object { $_.Enabled } |
    Select-Object SamAccountName, PasswordLastSet |
    Export-Csv -NoTypeInformation -Path "$pwd\asrep-roastable-accounts.csv"

Write-Host "Wrote asrep-roastable-accounts.csv"
