# Dotfiles

My personal configuration files for Arch Linux (i3wm) and Windows
(Windows Terminal + PowerShell 7 + VSCodium).

## Linux (Arch, i3wm)

- **Window Manager**: i3wm (`.config/i3`)
- **Status Bar**: Polybar (`.config/polybar`)
- **Terminal Emulator**: Alacritty (`.config/alacritty`)
- **App Launcher**: Rofi (`.config/rofi`)
- **System Monitor**: Btop (`.config/btop`)
- **Audio Visualizer**: Cava (`.config/cava`)
- **Text Editors**: Vim & Neovim (`.vim`, `.config/nvim`)
- **Shell & Init**: Bash (`.bashrc`) & Xinit (`.xinitrc`)

Restore:

```bash
git clone https://github.com/<your-username>/dotfiles.git ~/dotfiles
cp ~/dotfiles/.bashrc ~/.bashrc
cp ~/dotfiles/.xinitrc ~/.xinitrc
cp -r ~/dotfiles/.vim ~/.vim
cp -r ~/dotfiles/.config/* ~/.config/
```

## Windows

Everything for Windows lives under `windows/`, plus the VSCodium settings in
`vscodium/user/`.

- **Terminal**: Windows Terminal (`windows/windows-terminal/settings.json`)
  - JetBrainsMono Nerd Font as the default font
  - PowerShell 7 as the default profile
  - `elevate: true`, tabs hidden, title bar hidden
- **Shell**: PowerShell 7 (`windows/powershell/pwsh/Microsoft.PowerShell_profile.ps1`)
  - PSReadLine history-based predictions
  - Terminal-Icons
  - Oh My Posh prompt
  - `eza` aliased to `ls` (long, git, human-readable, icons)
- **Windows PowerShell 5.1**: `windows/powershell/windows-powershell/Microsoft.PowerShell_profile.ps1`
  - Same setup minus the `eza` alias
- **Prompt**: Oh My Posh theme (`windows/ohmyposh/arch.omp.json`)
  - User@host, path, git status, dotnet version, exit code
  - Right side: command duration and clock
- **Editor**: VSCodium (`vscodium/user/settings.json`)
  - Dark Modern theme, tabs in single mode, Vim extension
    with `jk` to escape
- **Packages**: see `windows/packages.md` for the winget list and
  Terminal-Icons install command

### Install

```powershell
git clone https://github.com/<your-username>/dotfiles.git $HOME\dotfiles
```

Windows Terminal settings are read from:

```
%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json
```

Copy the files into place (back up first):

```powershell
Copy-Item $HOME\dotfiles\windows\windows-terminal\settings.json "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
Copy-Item $HOME\dotfiles\windows\powershell\pwsh\Microsoft.PowerShell_profile.ps1 "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
Copy-Item $HOME\dotfiles\windows\powershell\windows-powershell\Microsoft.PowerShell_profile.ps1 "$env:USERPROFILE\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
New-Item -ItemType Directory "$env:USERPROFILE\.config\ohmyposh" -Force
Copy-Item $HOME\dotfiles\windows\ohmyposh\arch.omp.json "$env:USERPROFILE\.config\ohmyposh\arch.omp.json"
Copy-Item $HOME\dotfiles\vscodium\user\settings.json "$env:APPDATA\VSCodium\User\settings.json"
```

Then install the packages:

```powershell
winget install Microsoft.PowerShell, Microsoft.WindowsTerminal, JanDeDobbeleer.OhMyPosh, DEVCOM.JetBrainsMonoNerdFont, eza-community.eza, sharkdp.fd, BurntSushi.ripgrep.MSVC
Install-Module Terminal-Icons -Scope CurrentUser
```

Restart Windows Terminal. Icons must render as glyphs, not boxes — if not, the
Nerd Font is missing.
