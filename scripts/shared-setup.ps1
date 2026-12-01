# Copies the shared dotfiles (vim, neovim) into place.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$scripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $scripts
$shared = "$repo\shared"

function Install-Item {
    param([string]$Source, [string]$Target)

    if (Test-Path $Target) {
        Copy-Item $Target "$Target.bak" -Recurse -Force
        Write-Host "backed up $Target -> $Target.bak"
    }

    $parent = Split-Path -Parent $Target
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    Copy-Item $Source $Target -Recurse -Force
    Write-Host "installed $Target"
}

Install-Item "$shared\.vim" "$env:USERPROFILE\.vim"

# Neovim on Windows reads its config from %LOCALAPPDATA%\nvim, not ~/.config.
Install-Item "$shared\.config\nvim" "$env:LOCALAPPDATA\nvim"
