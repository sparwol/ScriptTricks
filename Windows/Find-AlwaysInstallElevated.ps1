# Checks the classic AlwaysInstallElevated privesc misconfig - if both the
# HKLM and HKCU policy keys are set to 1, any user can run an MSI as SYSTEM.

$hklm = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer' -Name AlwaysInstallElevated -ErrorAction SilentlyContinue
$hkcu = Get-ItemProperty -Path 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\Installer' -Name AlwaysInstallElevated -ErrorAction SilentlyContinue

$hklmSet = $hklm.AlwaysInstallElevated -eq 1
$hkcuSet = $hkcu.AlwaysInstallElevated -eq 1

[PSCustomObject]@{
    HKLM_Set     = $hklmSet
    HKCU_Set     = $hkcuSet
    Exploitable  = ($hklmSet -and $hkcuSet)
}

if ($hklmSet -and $hkcuSet) {
    Write-Host "EXPLOITABLE: build an MSI and run 'msiexec /quiet /qn /i payload.msi' for SYSTEM." -ForegroundColor Red
} else {
    Write-Host "Not exploitable - at least one of the two required keys is unset." -ForegroundColor Green
}
