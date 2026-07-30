[CmdletBinding()]
param(
    [string]$ComputerName = 'BATOCERA',
    [switch]$RunInstall
)

$ErrorActionPreference = 'Stop'
$ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$PackageRoot = Split-Path -Parent $ScriptRoot
$Source = Join-Path $PackageRoot 'batocera'
$Destination = "\\$ComputerName\share\system\diy-retro-pi"

if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
    throw "Dossier source introuvable : $Source"
}

Write-Host "Copie vers $Destination"
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
Get-ChildItem -LiteralPath $Source -Force | Copy-Item -Destination $Destination -Recurse -Force

Write-Host 'Copie terminée.'
Write-Host "Commande SSH : ssh root@$ComputerName"
Write-Host 'Puis : cd /userdata/system/diy-retro-pi && bash install.sh --reboot'

if ($RunInstall) {
    $ssh = Get-Command ssh -ErrorAction SilentlyContinue
    if (-not $ssh) {
        throw 'Le client OpenSSH Windows est absent. Installe la fonctionnalité Client OpenSSH ou lance la commande manuellement.'
    }
    & ssh "root@$ComputerName" 'cd /userdata/system/diy-retro-pi && bash install.sh --reboot'
    if ($LASTEXITCODE -ne 0) {
        throw "L'installation distante a échoué avec le code $LASTEXITCODE."
    }
}
