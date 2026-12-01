# Installs the tools my Windows dotfiles need. Safe to run twice.
$ErrorActionPreference = "Stop"

function Install-WingetPackage {
    param([string]$Id)

    # winget list exits non-zero when nothing matches, which means not installed.
    winget list --id $Id --exact --accept-source-agreements | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "already installed: $Id"
        return
    }

    winget install --id $Id --exact --accept-package-agreements --accept-source-agreements
}

Install-WingetPackage "Microsoft.PowerShell"
Install-WingetPackage "Microsoft.WindowsTerminal"
Install-WingetPackage "JanDeDobbeleer.OhMyPosh"
Install-WingetPackage "DEVCOM.JetBrainsMonoNerdFont"
Install-WingetPackage "eza-community.eza"
Install-WingetPackage "sharkdp.fd"
Install-WingetPackage "BurntSushi.ripgrep.MSVC"

# Terminal-Icons is a PowerShell module, not a winget package.
if (Get-Module -ListAvailable -Name Terminal-Icons) {
    Write-Host "already installed: Terminal-Icons"
} else {
    Install-Module Terminal-Icons -Scope CurrentUser -Force
}
