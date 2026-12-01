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
winget install VSCodium.VSCodium
winget install Neovim.Neovim
winget install vim.vim
winget install eza-community.eza
winget install sharkdp.fd
winget install BurntSushi.ripgrep.MSVC
winget install dbrgn.tealdeer
winget install sharkdp.bat
winget install junegunn.fzf
winget install ajeetdsouza.zoxide
winget install GitHub.cli
winget install dandavison.delta
git config --global core.pager delta
tldr --update
```

## Versions on this machine

| Package | Version |
| --- | --- |
| PowerShell | 7.7.0 |
| Windows Terminal | 1.25.3131.0 |
| JetBrainsMono Nerd Font | 3.3.0 |
| VSCodium | 1.143.17232 |
| Neovim | 0.11.0 |
| Vim | 9.2 |
| eza | 0.23.5 |
| fd | 10.5.0 |
| ripgrep | 15.2.0 |
| tldr (tealdeer) | 1.9.1 |
| bat | 0.26.1 |
| fzf | 0.75.0 |
| zoxide | 0.10.0 |
| gh | 2.103.3 |
| delta | 0.23.0 |

## Learning tools

- `tldr <command>` short examples instead of the full manual page.
- `bat <file>` prints a file with syntax colours and line numbers.
- `delta` readable diffs, used by git as the pager once configured.
- `fzf` fuzzy finder, good for history and picking files.
- `zoxide` `z <folder>` jumps to a folder I have visited before.
- `gh` issues, pull requests and repos from the terminal.

## PowerShell modules

PSReadLine 2.4.5 ships with PowerShell 7, nothing to install.

## Font

Windows Terminal profile defaults use `JetBrainsMono Nerd Font`. Without the
font the `eza` icons and Oh My Posh arrows render as boxes.
