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

# Learning tools: short command examples, readable files and diffs,
# fuzzy finding, fast folder jumping, GitHub from the terminal.
Install-WingetPackage "dbrgn.tealdeer"
Install-WingetPackage "sharkdp.bat"
Install-WingetPackage "junegunn.fzf"
Install-WingetPackage "ajeetdsouza.zoxide"
Install-WingetPackage "GitHub.cli"
Install-WingetPackage "dandavison.delta"

# Settings the tools need before they are useful.
git config --global core.pager delta
tldr --update
