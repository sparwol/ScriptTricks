# Snapshots the current process tree (PID, PPID, process, command line) so
# you can diff before/after a LOLBAS technique and show a client exactly
# what parent/child relationship their EDR should have alerted on.
param([string]$OutFile = "$pwd\process-tree-$(Get-Date -Format yyyyMMdd-HHmmss).csv")

Get-CimInstance Win32_Process |
    Select-Object ProcessId, ParentProcessId, Name, CommandLine |
    Export-Csv -NoTypeInformation -Path $OutFile

Write-Host "Wrote $OutFile"
