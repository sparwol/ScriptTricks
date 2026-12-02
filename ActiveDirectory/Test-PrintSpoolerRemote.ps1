# Checks whether the Print Spooler service is running on a list of remote
# hosts - recon step before PrintNightmare/spooler-based coercion testing,
# not an exploit itself.
param([Parameter(Mandatory)][string[]]$ComputerName)

foreach ($computer in $ComputerName) {
    try {
        $svc = Get-Service -ComputerName $computer -Name Spooler -ErrorAction Stop
        [PSCustomObject]@{ ComputerName = $computer; SpoolerStatus = $svc.Status }
    } catch {
        [PSCustomObject]@{ ComputerName = $computer; SpoolerStatus = "unreachable/denied" }
    }
} | Format-Table -AutoSize
