# Copy Belly Cart to the Alpha games host only. Does not touch gapi.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
scp index.html root@64.177.47.132:/var/www/games/racing/
if (Test-Path .\favicon.ico) {
    scp favicon.ico root@64.177.47.132:/var/www/games/racing/
}
