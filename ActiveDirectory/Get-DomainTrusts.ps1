# Enumerates domain/forest trusts - direction, type, and whether SID
# filtering/quarantine is on. Trust hopping and SID-history abuse both start
# here, and it's a five-second check worth doing on every internal engagement.

Get-ADTrust -Filter * |
    Select-Object Name, Direction, TrustType, TrustAttributes, SIDFilteringForestAware, SIDFilteringQuarantined |
    Format-Table -AutoSize

Write-Host "Direction 'Bidirectional' + no SID filtering = worth a closer look for cross-trust escalation."
