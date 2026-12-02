# Classic unquoted service path privesc check - a service binary path with a
# space and no surrounding quotes lets Windows try each path segment in turn,
# so a writable earlier segment can hijack execution.

Get-WmiObject Win32_Service | Where-Object {
    $_.PathName -notmatch '^"' -and
    $_.PathName -match '\s' -and
    $_.PathName -notmatch '^[a-zA-Z]:\\Windows\\'
} | Select-Object Name, PathName, StartName, StartMode
