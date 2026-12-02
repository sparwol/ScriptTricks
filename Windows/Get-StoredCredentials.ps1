# Lists what's sitting in Windows Credential Manager for the current user -
# cached creds here are frequently reused elsewhere and worth noting even
# when (as usual) the secret itself isn't retrievable without more work.
cmdkey /list

Write-Host "`nFor saved RDP/generic creds with recoverable secrets, follow up with mimikatz 'dpapi::cred' against the matching %LOCALAPPDATA%\Microsoft\Credentials\* blob."
