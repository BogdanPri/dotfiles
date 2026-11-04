####################################################################################
# - MODULES -
####################################################################################

Import-Module Terminal-Icons
Import-Module PSReadLine
Import-Module -Name Microsoft.WinGet.CommandNotFound
Import-Module -Name Microsoft.WinGet.Client
Import-Module posh-git
Import-Module UserUtils -DisableNameChecking

####################################################################################
# - VARIABLES -
####################################################################################

$env:EDITOR = "nvim"
$env:VISUAL = "nvim"

$env:NVIM_APPNAME = "nvim"
$env:CONDA_FZF_BACKEND = "mamba"

# $env:NVIM_LISTEN_ADDRESS = "\\.\pipe\vimtex"
# $env:NVIM_LISTEN_ADDRESS = "$env:USERPROFILE\.tmp\nvim"

####################################################################################
# - SHELL COLOURS -
####################################################################################

# oh-my-posh init pwsh --config "catppuccin_frappe" | Invoke-Expression
# oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/maxstolly/rose-pine.omp/main/rose-pine.omp.json' | Invoke-Expression
# Invoke-Expression (&starship init powershell)

# --------------------------------- PSREADLINE ---------------------------------- #

# Rosé Pine Dawn — PSReadLine
# Set-PSReadLineOption -Colors @{
#     Default            = '#575279' # Text
#     Comment            = '#9893a5' # Muted
#     Keyword            = '#286983' # Pine
#     String             = '#ea9d34' # Gold
#     Operator           = '#797593' # Subtle
#     Variable           = '#b4637a' # Love
#     Command            = '#907aa9' # Iris
#     Parameter          = '#d7827e' # Rose
#     Type               = '#56949f' # Foam
#     Number             = '#ea9d34' # Gold
#     Member             = '#56949f' # Foam
#     Emphasis           = '#b4637a' # Love
#     Error              = '#b4637a' # Love
#     ContinuationPrompt = '#797593' # Subtle
#     InlinePrediction   = '#9893a5' # Muted
#     Selection          = "`e[48;2;223;218;217m"
# }

####################################################################################
# - ALIASES -
####################################################################################

Set-Alias PasteCl Get-Clipboard
Set-Alias CopyCl Set-Clipboard
Set-Alias which Get-Command
Set-Alias touch New-Item
# Set-Alias doom "$env:APPDATA\.emacs.d\bin\doom.ps1"

####################################################################################
# - PYTHON ENV -
####################################################################################

#region mamba initialize
# !! Contents within this block are managed by 'mamba shell init' !!
$env:MAMBA_ROOT_PREFIX = "$env:USERPROFILE\Programs\miniconda3"
$env:MAMBA_EXE = "$env:USERPROFILE\Programs\miniconda3\Library\bin\mamba.exe"
(& $env:MAMBA_EXE 'shell' 'hook' -s 'powershell' -r $env:MAMBA_ROOT_PREFIX) | Out-String | Invoke-Expression
#endregion

#region conda initialize
# !! Contents within this block are managed by 'conda init' !!
# If (Test-Path "$env:USERPROFILE\Programs\miniconda3\Scripts\conda.exe") {
#     (& "$env:USERPROFILE\Programs\miniconda3\Scripts\conda.exe" "shell.powershell" "hook") | Out-String | ?{$_} | Invoke-Expression
# }
#endregion

####################################################################################
# - MISC CONFIG -
####################################################################################

# ------------------------------------ ZOXIDE ------------------------------------ #

Invoke-Expression (& { (zoxide init --cmd=cd powershell | Out-String) })

# ----------------------------------- ENCODING ----------------------------------- #

$OutputEncoding = [System.Text.UTF8Encoding]::new()

# ---------------------------------- FASTFETCH ----------------------------------- #

Clear-Host

if (Get-Command fastfetch -ErrorAction SilentlyContinue) {
  fastfetch -c "$env:USERPROFILE\.config\fastfetch\config2.jsonc"
}

# ---------------------------------- MAMBA-FZF ----------------------------------- #

Set-PSReadLineKeyHandler -Chord 'Ctrl+e' -ScriptBlock {
  # Clear the current line
  [Microsoft.PowerShell.PSConsoleReadLine]::RevertLine()

  # Insert and execute the command
  $null = conda-fzf
  [Microsoft.PowerShell.PSConsoleReadLine]::InvokePrompt()
}

####################################################################################
# - END -
####################################################################################
