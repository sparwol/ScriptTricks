# Quick check of what's actually watching before picking a LOLBAS technique:
# Defender status, any other registered AV product, and whether PowerShell
# Script Block Logging is turned on. Ties into the detection-notes section
# of ../README.md.

Write-Host "== Defender status ==" -ForegroundColor Cyan
Get-MpComputerStatus -ErrorAction SilentlyContinue |
    Select-Object AMServiceEnabled, AntispywareEnabled, RealTimeProtectionEnabled, AMEngineVersion

Write-Host "== Registered AV products ==" -ForegroundColor Cyan
Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntivirusProduct -ErrorAction SilentlyContinue |
    Select-Object displayName, productState

Write-Host "== PowerShell Script Block Logging ==" -ForegroundColor Cyan
Get-ItemProperty -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging' -ErrorAction SilentlyContinue

Write-Host "== Sysmon driver present? ==" -ForegroundColor Cyan
Get-Service -Name Sysmon* -ErrorAction SilentlyContinue
