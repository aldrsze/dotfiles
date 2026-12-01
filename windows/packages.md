# PowerShell / Windows Terminal packages

Tools the terminal setup depends on, installed with winget.

`scripts/windows-packages.ps1` runs the commands below and skips what is already
installed.

## Install everything

```powershell
winget install Microsoft.PowerShell
winget install Microsoft.WindowsTerminal
winget install JanDeDobbeleer.OhMyPosh
winget install DEVCOM.JetBrainsMonoNerdFont
winget install eza-community.eza
winget install sharkdp.fd
winget install BurntSushi.ripgrep.MSVC
```

## Versions on this machine

| Package | Version |
| --- | --- |
| PowerShell | 7.7.0 |
| Windows Terminal | 1.25.3131.0 |
| Oh My Posh | 33.0.0 |
| JetBrainsMono Nerd Font | 3.3.0 |
| eza | 0.23.5 |
| fd | 10.5.0 |
| ripgrep | 15.2.0 |

## PowerShell modules

PSReadLine 2.4.5 ships with PowerShell 7, nothing to install.

Terminal-Icons 0.11.0 is installed for current user:

```powershell
Install-Module Terminal-Icons -Scope CurrentUser
```

Installed into `C:\Program Files\WindowsPowerShell\Modules`, which both
Windows PowerShell and PowerShell 7 read.

## Font

Windows Terminal profile defaults use `JetBrainsMono Nerd Font`. Without the
font the Oh My Posh arrows and Terminal-Icons glyphs render as boxes.
