# Suggestions from my own history.
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Tab-completion menus for common tools.
Import-Module PSCompletions

# eza instead of the plain directory listing.
function eza { eza.exe -l --git -h --icons @args }
Set-Alias -Name ls -Value eza -Option AllScope

# Prompt from Oh My Posh, so it has to be last.
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\ohmyposh\arch.omp.json" | Invoke-Expression

# z <folder> jumps to a folder I have visited before.
# Must come after Oh My Posh: it hooks the prompt function.
Invoke-Expression (zoxide init powershell | Out-String)
