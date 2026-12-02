# Thin wrapper around `netsh interface portproxy` for quick pivot setup/
# teardown instead of retyping the full syntax each time.
param(
    [Parameter(Mandatory)][ValidateSet('add', 'remove', 'list')][string]$Action,
    [int]$ListenPort,
    [string]$ConnectAddress,
    [int]$ConnectPort
)

switch ($Action) {
    'add'    { netsh interface portproxy add v4tov4 listenport=$ListenPort listenaddress=0.0.0.0 connectaddress=$ConnectAddress connectport=$ConnectPort }
    'remove' { netsh interface portproxy delete v4tov4 listenport=$ListenPort listenaddress=0.0.0.0 }
    'list'   { netsh interface portproxy show v4tov4 }
}
