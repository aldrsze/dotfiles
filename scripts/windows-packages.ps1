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
Install-WingetPackage "VSCodium.VSCodium"
Install-WingetPackage "Neovim.Neovim"
Install-WingetPackage "vim.vim"
Install-WingetPackage "eza-community.eza"
Install-WingetPackage "sharkdp.fd"
Install-WingetPackage "BurntSushi.ripgrep.MSVC"

# Extra tools: short command examples, readable files and diffs,
# fuzzy finding, fast folder jumping, GitHub from the terminal.
Install-WingetPackage "dbrgn.tealdeer"
Install-WingetPackage "sharkdp.bat"
Install-WingetPackage "junegunn.fzf"
Install-WingetPackage "ajeetdsouza.zoxide"
Install-WingetPackage "GitHub.cli"
Install-WingetPackage "dandavison.delta"

# PowerShell modules that are not on winget.
function Install-PSModule {
    param([string]$Name)

    $found = Get-Module -ListAvailable $Name
    if ($found) {
        Write-Host "already installed: $Name"
        return
    }

    Install-Module $Name -Scope CurrentUser -Force
}

# Smarter predictions than history alone.
Install-PSModule "Microsoft.PowerShell.Predictor"

# Windows PowerShell 5.1 only reads modules from its own folder, so install
# a second copy there.
$winpsModule = "$env:USERPROFILE\Documents\WindowsPowerShell\Modules\Microsoft.PowerShell.Predictor"
if (-not (Test-Path $winpsModule)) {
    powershell.exe -NoProfile -Command "Install-Module Microsoft.PowerShell.Predictor -Scope CurrentUser -Force"
}

# Settings the tools need before they are useful.
git config --global core.pager delta
tldr --update
