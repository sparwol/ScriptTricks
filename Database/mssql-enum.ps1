# Once you have working MSSQL creds (SQL auth), pulls server/version info
# and checks whether xp_cmdshell is enabled - and whether sp_configure lets
# the current login turn it on. Needs: SqlServer module or sqlcmd on PATH.
param(
    [Parameter(Mandatory)][string]$ServerInstance,
    [Parameter(Mandatory)][string]$Username,
    [Parameter(Mandatory)][string]$Password
)

$cred = @{ ServerInstance = $ServerInstance; Username = $Username; Password = $Password }

Write-Host "== Version/edition ==" -ForegroundColor Cyan
Invoke-Sqlcmd @cred -Query "SELECT @@VERSION AS Version, SERVERPROPERTY('Edition') AS Edition"

Write-Host "== xp_cmdshell status ==" -ForegroundColor Cyan
Invoke-Sqlcmd @cred -Query "EXEC sp_configure 'xp_cmdshell'"

Write-Host "`nIf 'run_value' is 0, try enabling it (requires sysadmin or sufficient CONTROL SERVER rights):" -ForegroundColor Yellow
Write-Host "EXEC sp_configure 'show advanced options', 1; RECONFIGURE; EXEC sp_configure 'xp_cmdshell', 1; RECONFIGURE;"
