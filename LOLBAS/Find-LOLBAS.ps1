# Checks which LOLBAS-relevant binaries exist and are reachable via PATH on
# this host - the "what do I actually have to work with" check on a locked-
# down box, before picking a technique from ../README.md.

$binaries = @(
    'mshta.exe','regsvr32.exe','rundll32.exe','msbuild.exe','installutil.exe',
    'regasm.exe','regsvcs.exe','cscript.exe','wscript.exe','wmic.exe',
    'certutil.exe','bitsadmin.exe','curl.exe','tar.exe','finger.exe',
    'netsh.exe','sc.exe','schtasks.exe','dsquery.exe','dsget.exe',
    'ldifde.exe','csvde.exe','dnscmd.exe'
)

$binaries | ForEach-Object {
    $path = (Get-Command $_ -ErrorAction SilentlyContinue).Source
    [PSCustomObject]@{
        Binary  = $_
        Present = [bool]$path
        Path    = $path
    }
} | Format-Table -AutoSize
