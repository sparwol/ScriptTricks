# Fast local host recon dump - identity, network, non-Microsoft services and
# scheduled tasks. Mirrors the first few minutes of manual post-exploitation
# triage into one file instead of running each command by hand.

$out = "$pwd\local-enum-$env:COMPUTERNAME.txt"

"== whoami /all ==" | Out-File $out
whoami /all | Out-File $out -Append

"== systeminfo ==" | Out-File $out -Append
systeminfo | Out-File $out -Append

"== ipconfig /all ==" | Out-File $out -Append
ipconfig /all | Out-File $out -Append

"== Services (non-Windows paths) ==" | Out-File $out -Append
Get-WmiObject Win32_Service |
    Where-Object { $_.PathName -notmatch '^"?C:\\Windows\\' } |
    Select-Object Name, StartName, PathName |
    Format-Table -AutoSize | Out-File $out -Append

"== Scheduled Tasks (non-Microsoft) ==" | Out-File $out -Append
Get-ScheduledTask |
    Where-Object { $_.TaskPath -notmatch '\\Microsoft\\' } |
    Select-Object TaskName, TaskPath, State |
    Format-Table -AutoSize | Out-File $out -Append

Write-Host "Wrote $out"
