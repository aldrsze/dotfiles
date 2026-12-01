# Dotfiles

Configs for Arch Linux (i3wm) and Windows (Windows Terminal + PowerShell 7),
plus the scripts that put them in place. I use both daily.

## Install

```bash
git clone https://github.com/aldrsze/dotfiles.git ~/dotfiles
~/dotfiles/scripts/linux-packages.sh
~/dotfiles/scripts/linux-setup.sh
```

```powershell
git clone https://github.com/aldrsze/dotfiles.git $HOME\dotfiles
$HOME\dotfiles\scripts\windows-packages.ps1
$HOME\dotfiles\scripts\windows-setup.ps1
```

Both are safe to run twice. Anything they replace is moved to `<name>.bak`
first. Restart the terminal when they finish.

## Layout

```
linux/     i3, polybar, alacritty, rofi, btop, cava, bash, xinit
windows/   Windows Terminal, PowerShell, Oh My Posh, VSCodium
shared/    Vim, Neovim, VSCodium settings used on both systems
scripts/   One installer per platform, plus two shared ones
```

## Scripts

| Script | What it does |
| --- | --- |
| `linux-packages.sh` | Installs Arch packages with `pacman`, then `fc-cache -fv` |
| `linux-setup.sh` | Symlinks the Linux configs into `$HOME`, runs the shared setup |
| `windows-packages.ps1` | Installs tools with `winget`, sets up `delta` and `tldr` |
| `windows-setup.ps1` | Copies the Windows configs into place, runs the shared setup |
| `shared-setup.sh` | Symlinks Vim and Neovim into `$HOME` (Linux) |
| `shared-setup.ps1` | Copies Vim and Neovim into place (Windows) |

Linux uses symlinks, so editing the repo edits the live config. Windows uses
copies, because symlinks there need admin rights.

## Linux

- i3wm with Polybar, Rofi, Alacritty, Btop and Cava
- Bash (`.bashrc`) and `.xinitrc`
- Vim, Neovim and VSCodium from `shared/`

## Windows

- Windows Terminal: JetBrainsMono Nerd Font, PowerShell 7 as the default
  profile, acrylic background at 50% opacity, tabs and title bar hidden
- PowerShell 7: PSReadLine history predictions, PSCompletions Tab menus,
  `eza` as `ls`, `zoxide` for `z <folder>` jumps
- Oh My Posh prompt: user@host, path, git branch with dirty markers, `>` turns
  red after a failed command
- Windows PowerShell 5.1 gets the same profile minus `eza`
- PSCompletions adds Tab menus for git, winget, oh-my-posh, eza, fd, rg, bat,
  fzf, zoxide, gh, delta, nvim, dotnet, pwsh, opencode and wt
- `windows/packages.md` lists the versions installed on this machine

The package script also installs six tools:

| Tool | Use |
| --- | --- |
| `tldr` | Short examples instead of full manual pages |
| `bat` | Read files with colours and line numbers |
| `delta` | Readable diffs, set as git's pager |
| `fzf` | Fuzzy find among lists and files |
| `zoxide` | Jump to folders you have visited before |
| `gh` | Issues and pull requests from the terminal |

## Shared

Vim, Neovim and VSCodium settings work on both systems:

| | Vim | Neovim | VSCodium |
| --- | --- | --- | --- |
| Linux | `~/.vim` | `~/.config/nvim` | `~/.config/VSCodium/User/settings.json` |
| Windows | `%USERPROFILE%\.vim` | `%LOCALAPPDATA%\nvim` | `%APPDATA%\VSCodium\User\settings.json` |

On Windows, Neovim reads `%LOCALAPPDATA%\nvim`, not `~/.config`. The Windows
VSCodium settings are the shared file plus two Windows-only keys, so change
both when you edit one.
