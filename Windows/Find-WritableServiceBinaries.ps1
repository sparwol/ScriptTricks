# For every service, checks whether the current user has write access to
# its binary path - a writable service binary owned by SYSTEM/admin is a
# direct privesc (replace the binary, restart the service).

Get-WmiObject Win32_Service | ForEach-Object {
    $svc = $_
    $exePath = ($svc.PathName -replace '^"?([^"]+\.exe)"?.*', '$1')
    if (Test-Path $exePath -ErrorAction SilentlyContinue) {
        try {
            $acl = Get-Acl $exePath
            $writable = $acl.Access | Where-Object {
                $_.FileSystemRights -match 'Write|FullControl|Modify' -and
                ($_.IdentityReference -match [Regex]::Escape($env:USERNAME) -or $_.IdentityReference -match 'Everyone|Authenticated Users|Users')
            }
            if ($writable) {
                [PSCustomObject]@{ Service = $svc.Name; Path = $exePath; StartName = $svc.StartName; WritableBy = ($writable.IdentityReference -join '; ') }
            }
        } catch {}
    }
} | Format-Table -AutoSize
