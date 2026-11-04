# Rosé Pine Dawn — Terminal-Icons

$theme = Get-TerminalIconsColorTheme
$dawn = $theme['devblackops_light'].Clone()
$dawn.Name = 'rose-pine-dawn'

# Dawn palette
$palette = @{
    Love   = 'b4637a'
    Gold   = 'ea9d34'
    Rose   = 'd7827e'
    Pine   = '286983'
    Foam   = '56949f'
    Iris   = '907aa9'
    Subtle = '797593'
}

# Remap all existing colours to the closest Dawn accent
$accents = @('Love', 'Gold', 'Rose', 'Pine', 'Foam', 'Iris')

function ConvertTo-DawnColor {
    param([string]$Hex)

    $hex = $Hex.TrimStart('#')
    $rgb = @(
        [Convert]::ToInt32($hex.Substring(0, 2), 16)
        [Convert]::ToInt32($hex.Substring(2, 2), 16)
        [Convert]::ToInt32($hex.Substring(4, 2), 16)
    )

    $best = $palette.Iris
    $minDistance = [double]::PositiveInfinity

    foreach ($name in $accents) {
        $candidate = $palette[$name]
        $distance = 0

        for ($i = 0; $i -lt 3; $i++) {
            $component = [Convert]::ToInt32(
                $candidate.Substring($i * 2, 2), 16
            )
            $distance += [math]::Pow($rgb[$i] - $component, 2)
        }

        if ($distance -lt $minDistance) {
            $minDistance = $distance
            $best = $candidate
        }
    }

    return $best
}

function Update-Colors {
    param([hashtable]$Table)

    foreach ($key in @($Table.Keys)) {
        if ($Table[$key] -is [hashtable]) {
            Update-Colors $Table[$key]
        }
        elseif ($Table[$key] -match '^#?[0-9a-fA-F]{6}$') {
            $Table[$key] = ConvertTo-DawnColor $Table[$key]
        }
    }
}

Update-Colors $dawn.Types

# Directory overrides
$dirs = $dawn.Types.Directories
$dirs.symlink = $palette.Iris
$dirs.junction = $palette.Iris

foreach ($name in @('src', 'development', 'projects', 'tests')) {
    $dirs.WellKnown[$name] = $palette.Pine
}

foreach ($name in @('docs', 'documents', 'desktop')) {
    $dirs.WellKnown[$name] = $palette.Rose
}

foreach ($name in @('.git', '.github', '.config', '.vscode')) {
    $dirs.WellKnown[$name] = $palette.Gold
}

# File extension overrides
$files = $dawn.Types.Files

$extensions = @{
    Iris = @(
        '.c', '.h', '.cpp', '.hpp', '.cxx',
        '.cs', '.rs', '.go', '.java', '.lua',
        '.m', '.f90', '.f95', '.jl'
    )
    Foam = @(
        '.ps1', '.psm1', '.psd1', '.py',
        '.sh', '.bat', '.cmd', '.ipynb'
    )
    Gold = @(
        '.json', '.yaml', '.yml', '.toml',
        '.ini', '.cfg', '.conf', '.xml'
    )
    Rose = @(
        '.md', '.txt', '.pdf', '.docx',
        '.tex', '.rtf'
    )
    Love = @(
        '.zip', '.7z', '.rar', '.tar',
        '.gz', '.xz'
    )
    Pine = @(
        '.exe', '.dll', '.msi'
    )
}

foreach ($group in $extensions.Keys) {
    foreach ($ext in $extensions[$group]) {
        $files[$ext] = $palette[$group]
    }
}

# Well-known files
foreach ($name in @('README', 'README.md', 'README.txt')) {
    $files.WellKnown[$name] = $palette.Rose
}

foreach ($name in @('.gitignore', '.gitconfig', '.gitattributes')) {
    $files.WellKnown[$name] = $palette.Gold
}

# Save and register the theme
$path = Join-Path $HOME 'rose-pine-dawn.psd1'
$dawn | Out-Null

# Export as a PowerShell data file
$lines = @(
    '@{'
    "    Name = 'rose-pine-dawn'"
)

function ConvertTo-Psd1 {
    param(
        [hashtable]$Table,
        [int]$Indent = 4
    )

    $output = @()
    $pad = ' ' * $Indent

    foreach ($key in ($Table.Keys | Sort-Object)) {
        $quotedKey = "'" + $key.Replace("'", "''") + "'"

        if ($Table[$key] -is [hashtable]) {
            $output += "$pad$quotedKey = @{"
            $output += ConvertTo-Psd1 $Table[$key] ($Indent + 4)
            $output += "$pad}"
        }
        else {
            $value = [string]$Table[$key]
            $output += "$pad$quotedKey = '$value'"
        }
    }

    return $output
}

$lines += '    Types = @{'
$lines += ConvertTo-Psd1 $dawn.Types 8
$lines += '    }'
$lines += '}'

$lines | Set-Content -Path $path -Encoding utf8

Add-TerminalIconsColorTheme -Path $path
Set-TerminalIconsTheme -ColorTheme 'rose-pine-dawn'
