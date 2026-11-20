Set-PSReadLineOption -PredictionSource History

Import-Module -Name Terminal-Icons

oh-my-posh init pwsh --config "$env:USERPROFILE\.config\ohmyposh\arch.omp.json" | Invoke-Expression
