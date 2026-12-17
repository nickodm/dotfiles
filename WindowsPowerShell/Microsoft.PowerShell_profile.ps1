$dotfiles = "$HOME\dotfiles"

If (Get-Command oh-my-posh) {
    function Set-OmpTheme {
        param ($Theme)

        $ompthemes = "$dotfiles\oh-my-posh\dot-config\oh-my-posh"
        $statefile = "$env:LOCALAPPDATA\omp-theme.last"

        If ($Theme) {
            oh-my-posh init pwsh -c "$ompthemes\$Theme.toml" | iex
            Write-Output $Theme | Out-File $statefile
        } elseif ([System.Io.File]::Exists($statefile)) {
            $Theme = Get-Content $statefile
            oh-my-posh init pwsh -c "$ompthemes\$Theme.toml" | iex
        } else {
            Write-Error "No hay tema predeterminado."
            return 1
        }
    }

    Set-OmpTheme
    Set-Alias -Name omp-theme -Value Set-OmpTheme
}
