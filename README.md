# Dotfiles

My personal configuration files for Arch Linux (i3wm) and Windows
(Windows Terminal + PowerShell 7 + VSCodium).

```
linux/     Arch Linux: i3, polybar, alacritty, rofi, btop, cava, bash, xinit
windows/   Windows Terminal, PowerShell, Oh My Posh, VSCodium
shared/    Vim, Neovim and the common VSCodium settings, used on both systems
scripts/   Every install script, in one place
```

All scripts live in `scripts/`:

| Script | What it does |
| --- | --- |
| `scripts/linux-packages.sh` | Installs the Arch packages with `pacman` |
| `scripts/linux-setup.sh` | Links the Linux configs into `$HOME`, then runs the shared setup |
| `scripts/windows-packages.ps1` | Installs the tools with `winget` |
| `scripts/windows-setup.ps1` | Copies the Windows configs into place, then runs the shared setup |
| `scripts/shared-setup.sh` | Links Vim and Neovim into `$HOME` (Linux) |
| `scripts/shared-setup.ps1` | Copies Vim and Neovim into place (Windows) |

`linux-setup.sh` links files with symlinks, so editing the repo edits the live
config. `windows-setup.ps1` copies files instead, because Windows symlinks need
admin rights. Both move anything they replace to `<name>.bak` first.

## Linux (Arch, i3wm)

- **Window Manager**: i3wm (`linux/.config/i3`)
- **Status Bar**: Polybar (`linux/.config/polybar`)
- **Terminal Emulator**: Alacritty (`linux/.config/alacritty`)
- **App Launcher**: Rofi (`linux/.config/rofi`)
- **System Monitor**: Btop (`linux/.config/btop`)
- **Audio Visualizer**: Cava (`linux/.config/cava`)
- **Shell & Init**: Bash (`linux/.bashrc`) & Xinit (`linux/.xinitrc`)
- **Text Editors**: Vim & Neovim (`shared/.vim`, `shared/.config/nvim`)
- **Editor**: VSCodium (`shared/vscodium/user/settings.json`)

Install:

```bash
git clone https://github.com/aldrsze/dotfiles.git ~/dotfiles
~/dotfiles/scripts/linux-packages.sh
~/dotfiles/scripts/linux-setup.sh
```

`linux-packages.sh` installs the packages with `pacman`, skips the ones you already
have, then runs `fc-cache -fv` so the Nerd Font is picked up.

## Windows

- **Terminal**: Windows Terminal (`windows/windows-terminal/settings.json`)
  - JetBrainsMono Nerd Font as the default font
  - PowerShell 7 as the default profile
  - Acrylic background at 50% opacity, 10px padding
  - Tabs and title bar hidden
- **Shell**: PowerShell 7 (`windows/powershell/pwsh/Microsoft.PowerShell_profile.ps1`)
  - PSReadLine history predictions, Tab for menu complete
  - `zoxide` for `z <folder>` jumps, `eza` aliased to `ls`
- **Windows PowerShell 5.1**: `windows/powershell/windows-powershell/Microsoft.PowerShell_profile.ps1`
  - Same setup minus the `eza` alias
- **Prompt**: Oh My Posh theme (`windows/ohmyposh/arch.omp.json`)
  - User@host, path, git branch with dirty markers, `>` turns red on a failed command
- **Learning tools**, installed by `windows-packages.ps1`
  - `tldr` short command examples, `bat` readable files, `delta` readable
    diffs, `fzf` fuzzy finding, `zoxide` fast folder jumping, `gh` GitHub
    from the terminal
- **Editor**: VSCodium (`windows/vscodium/user/settings.json`)
  - Dark Modern theme, tabs in single mode, Vim extension
    with `jk` to escape
  - Full copy of the shared settings plus the Windows-only keys:
    `terminal.external.windowsExec` (`wt.exe`) and
    `dotnetAcquisitionExtension.existingDotnetPath` (`C:/Program Files/dotnet`)
- **Packages**: `scripts/windows-packages.ps1` installs them with `winget`;
  `windows/packages.md` lists the versions on this machine

Install:

```powershell
git clone https://github.com/<your-username>/dotfiles.git $HOME\dotfiles
$HOME\dotfiles\scripts\windows-packages.ps1
$HOME\dotfiles\scripts\windows-setup.ps1
```

`windows-packages.ps1` installs the tools with `winget` and skips the ones you already
have, then sets `delta` as git's pager and downloads the `tldr` pages. The
JetBrainsMono Nerd Font is one of them; without it the `eza` icons
and Oh My Posh arrows render as boxes.

Restart Windows Terminal afterwards so the new font and profile are used.

## Shared (Vim, Neovim, VSCodium)

- **Vim**: `shared/.vim` (colors, fzf, keybinds, lightline, lsp, options,
  plugins, vimwiki)
- **Neovim**: `shared/.config/nvim` (lazy.nvim based config)
- **VSCodium**: `shared/vscodium/user/settings.json` (settings that work on
  both systems)

The scripts handle the platform difference:

| | Vim config | Neovim config | VSCodium settings |
| --- | --- | --- | --- |
| Linux | `~/.vim` (symlink) | `~/.config/nvim` (symlink) | `~/.config/VSCodium/User/settings.json` (symlink) |
| Windows | `%USERPROFILE%\.vim` | `%LOCALAPPDATA%\nvim` | `%APPDATA%\VSCodium\User\settings.json` |

On Windows, Neovim reads its config from `%LOCALAPPDATA%\nvim`, not `~/.config`,
so `scripts/shared-setup.ps1` copies it there.

VSCodium needs two keys that only make sense on Windows, so
`windows/vscodium/user/settings.json` is a full copy of the shared file with
those keys added at the bottom. When you change one, change the other.
