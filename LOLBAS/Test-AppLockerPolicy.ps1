# Dumps the effective AppLocker policy and tests a handful of common LOLBAS
# binaries against it, so you know up front which proxied-execution rows
# from ../README.md are actually blocked on this host vs. just unmonitored.

$policy = Get-AppLockerPolicy -Effective
$policy.RuleCollections | ForEach-Object { $_ } | Format-Table -AutoSize

$testBinaries = @(
    'C:\Windows\System32\mshta.exe',
    'C:\Windows\System32\regsvr32.exe',
    'C:\Windows\System32\rundll32.exe',
    'C:\Windows\System32\wscript.exe',
    'C:\Windows\System32\wbem\wmic.exe'
)

foreach ($bin in $testBinaries) {
    if (Test-Path $bin) {
        $result = Test-AppLockerPolicy -PolicyObject $policy -Path $bin -User $env:USERNAME
        [PSCustomObject]@{ Binary = $bin; PolicyDecision = $result.PolicyDecision }
    }
} | Format-Table -AutoSize
