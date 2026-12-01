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

# Tab-completion menus for common tools.
Install-PSModule "PSCompletions"

# Which tools get a Tab menu. Add or remove names here.
$completionTools = "git", "winget", "oh-my-posh", "eza", "fd", "rg", "bat",
    "fzf", "zoxide", "gh", "delta", "nvim", "dotnet", "pwsh", "opencode", "wt"

# Settings the tools need before they are useful.
git config --global core.pager delta
tldr --update

# Last, so a broken module cannot stop the install above.
Import-Module PSCompletions
if (-not $PSCompletions) {
    Write-Host "PSCompletions did not load, skipping Tab menus"
} else {
    foreach ($tool in $completionTools) {
        psc add $tool | Out-Null
    }
}
