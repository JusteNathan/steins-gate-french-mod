# Installateur / desinstallateur de la traduction francaise de STEINS;GATE (Windows).
# Usage : Traduction-Francaise.bat [install|uninstall|status] [--path DOSSIER_JEU]
# Sans argument : menu interactif.
# DOSSIER_JEU = ...\steamapps\common\STEINS;GATE (contient Game.exe et USRDIR\).
$ErrorActionPreference = 'Stop'

$ScriptDir    = Split-Path -Parent $MyInvocation.MyCommand.Path
$ModDir       = Join-Path $ScriptDir 'mod'
$SubDir       = 'USRDIR'
$Files        = @('script.mpk', 'system.mpk')
$GameRel      = 'steamapps\common\STEINS;GATE'
$BackupSuffix = '.orig-FR'

function Say([string]$Text) { Write-Host $Text }
function Err([string]$Text) { [Console]::Error.WriteLine($Text) }

function Test-GameDir([string]$Dir) {
    if (-not $Dir) { return $false }
    if (-not (Test-Path -LiteralPath (Join-Path $Dir 'Game.exe') -PathType Leaf)) { return $false }
    foreach ($f in $Files) {
        if (-not (Test-Path -LiteralPath (Join-Path (Join-Path $Dir $SubDir) $f) -PathType Leaf)) { return $false }
    }
    return $true
}

function Find-Game {
    $roots = New-Object System.Collections.Generic.List[string]
    foreach ($key in @('HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam')) {
        if (Test-Path $key) {
            $props = Get-ItemProperty $key
            if ($props.SteamPath)   { $roots.Add($props.SteamPath) }
            if ($props.InstallPath) { $roots.Add($props.InstallPath) }
        }
    }
    foreach ($var in @('ProgramFiles(x86)', 'ProgramFiles')) {
        $base = [Environment]::GetEnvironmentVariable($var)
        if ($base) { $roots.Add((Join-Path $base 'Steam')) }
    }

    $libraries = New-Object System.Collections.Generic.List[string]
    foreach ($root in $roots) {
        if ($libraries -notcontains $root) { $libraries.Add($root) }
        $vdf = Join-Path $root 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($line in Get-Content -LiteralPath $vdf) {
                if ($line -match '"path"\s+"([^"]+)"') {
                    $lib = $Matches[1].Replace('\\', '\')
                    if ($libraries -notcontains $lib) { $libraries.Add($lib) }
                }
            }
        }
    }

    foreach ($lib in $libraries) {
        $candidate = Join-Path $lib $GameRel
        if (Test-GameDir $candidate) { return $candidate }
    }
    return $null
}

function Resolve-Game([string]$Custom) {
    if ($Custom) { return $Custom }
    return (Find-Game)
}

function Test-Payload {
    foreach ($f in $Files) {
        if (-not (Test-Path -LiteralPath (Join-Path $ModDir $f) -PathType Leaf)) {
            Err "Fichier du mod manquant : $(Join-Path $ModDir $f)"
            return $false
        }
    }
    return $true
}

function Test-GameRunning {
    foreach ($name in @('Game', 'Launcher')) {
        if (Get-Process -Name $name -ErrorAction SilentlyContinue) { return $true }
    }
    return $false
}

function Test-SameFile([string]$A, [string]$B) {
    $ha = (Get-FileHash -LiteralPath $A -Algorithm SHA256).Hash
    $hb = (Get-FileHash -LiteralPath $B -Algorithm SHA256).Hash
    return ($ha -eq $hb)
}

function Get-Target([string]$Game, [string]$File) {
    return (Join-Path (Join-Path $Game $SubDir) $File)
}

function Do-Install([string]$Game) {
    if (-not (Test-Payload)) { return $false }
    if (Test-GameRunning) {
        Err "Le jeu est lance. Ferme STEINS;GATE puis relance l'installation."
        return $false
    }
    if (-not (Test-GameDir $Game)) {
        Err "Dossier du jeu invalide : $Game"
        Err "Attendu : ...\STEINS;GATE (avec Game.exe et USRDIR\script.mpk, USRDIR\system.mpk)."
        return $false
    }
    foreach ($f in $Files) {
        $target = Get-Target $Game $f
        $backup = $target + $BackupSuffix
        if (Test-Path -LiteralPath $backup -PathType Leaf) {
            if (Test-SameFile $backup (Join-Path $ModDir $f)) {
                Err "La sauvegarde d'origine de $f contient deja le mod : elle a ete ecrasee. Repare le jeu dans Steam (Verifier l'integrite des fichiers), puis reinstalle."
                return $false
            }
        } else {
            try {
                Copy-Item -LiteralPath $target -Destination $backup -Force
            } catch {
                Err "Sauvegarde impossible : $backup ($($_.Exception.Message))"
                return $false
            }
            if (-not (Test-SameFile $target $backup)) {
                Err "Verification de la sauvegarde echouee : $backup"
                return $false
            }
        }
    }
    foreach ($f in $Files) {
        $target = Get-Target $Game $f
        try {
            Copy-Item -LiteralPath (Join-Path $ModDir $f) -Destination $target -Force
        } catch {
            Err "Copie impossible : $target ($($_.Exception.Message))"
            return $false
        }
        if (-not (Test-SameFile (Join-Path $ModDir $f) $target)) {
            Err "Verification echouee apres copie : $target"
            return $false
        }
    }
    Say "Traduction francaise installee dans : $Game"
    Say "Originaux sauvegardes : $Game\$SubDir\*$BackupSuffix"
    Say "Lance le jeu : les textes sont en francais."
    return $true
}

function Do-Uninstall([string]$Game) {
    if (Test-GameRunning) {
        Err "Le jeu est lance. Ferme STEINS;GATE puis relance la desinstallation."
        return $false
    }
    if (-not (Test-Path -LiteralPath $Game -PathType Container)) {
        Err "Dossier introuvable : $Game"
        return $false
    }
    foreach ($f in $Files) {
        $target = Get-Target $Game $f
        $backup = $target + $BackupSuffix
        if (-not (Test-Path -LiteralPath $backup -PathType Leaf)) {
            Err "Sauvegarde d'origine introuvable : $backup"
            Err "Pour restaurer le jeu : Steam > STEINS;GATE > Proprietes > Fichiers installes > Verifier l'integrite des fichiers du jeu."
            return $false
        }
        if (Test-SameFile $backup (Join-Path $ModDir $f)) {
            Err "La sauvegarde d'origine de $f contient le mod : restauration refusee. Repare le jeu dans Steam (Verifier l'integrite des fichiers)."
            return $false
        }
    }
    foreach ($f in $Files) {
        $target = Get-Target $Game $f
        $backup = $target + $BackupSuffix
        try {
            Copy-Item -LiteralPath $backup -Destination $target -Force
        } catch {
            Err "Restauration impossible : $target ($($_.Exception.Message))"
            return $false
        }
        if (-not (Test-SameFile $backup $target)) {
            Err "Verification echouee apres restauration : $target"
            return $false
        }
        Remove-Item -LiteralPath $backup -Force
    }
    Say "Traduction francaise desinstallee (script.mpk et system.mpk d'origine restaures)."
    Say "Le jeu est revenu a son etat d'origine (anglais)."
    return $true
}

function Do-Status([string]$Game) {
    if (-not (Test-Path -LiteralPath $Game -PathType Container)) {
        Err "Dossier introuvable : $Game"
        return $false
    }
    Say "Dossier : $Game"
    $backups = 0
    foreach ($f in $Files) {
        $target = Get-Target $Game $f
        $backup = $target + $BackupSuffix
        if (-not (Test-Path -LiteralPath $target -PathType Leaf)) {
            $state = 'absent'
        } elseif (Test-SameFile (Join-Path $ModDir $f) $target) {
            $state = 'installe (identique au mod)'
        } elseif ((Test-Path -LiteralPath $backup -PathType Leaf) -and (Test-SameFile $backup $target)) {
            $state = 'original (mod non installe)'
        } else {
            $state = 'different du mod (original, ou jeu mis a jour)'
        }
        Say ("  {0,-24} {1}" -f ("$SubDir\$f"), $state)
        if ((Test-Path -LiteralPath $backup -PathType Leaf) -and -not (Test-SameFile $backup (Join-Path $ModDir $f))) { $backups++ }
    }
    if ($backups -eq $Files.Count) {
        Say "Sauvegardes d'origine : presentes ($Game\$SubDir\*$BackupSuffix)"
    } elseif ($backups -eq 0) {
        Say "Sauvegardes d'origine : absentes"
    } else {
        Say "Sauvegardes d'origine : incompletes ($backups/$($Files.Count))"
    }
    return $true
}

function Show-Usage {
    Say "Usage : Traduction-Francaise.bat [install|uninstall|status] [--path DOSSIER_JEU]"
    Say "Sans argument : menu interactif."
    Say "DOSSIER_JEU = ...\steamapps\common\STEINS;GATE (detecte automatiquement sinon)."
}

$action = ''
$customPath = ''
$i = 0
while ($i -lt $args.Count) {
    $a = [string]$args[$i]
    switch ($a) {
        'install'   { $action = $a }
        'uninstall' { $action = $a }
        'status'    { $action = $a }
        '--path' {
            $i++
            if ($i -ge $args.Count) { Err "--path attend un dossier"; exit 2 }
            $customPath = [string]$args[$i]
        }
        default { Err "Option inconnue : $a"; Show-Usage; exit 2 }
    }
    $i++
}

$game = Resolve-Game $customPath
if (-not $game) {
    if ($action) {
        Err "Jeu introuvable automatiquement. Relance avec --path DOSSIER_JEU."
        exit 1
    }
    Err "Jeu introuvable automatiquement."
    $customPath = Read-Host "Chemin du dossier STEINS;GATE"
    $game = Resolve-Game $customPath
    if (-not $game -or -not (Test-Path -LiteralPath $game -PathType Container)) {
        Err "Dossier invalide."
        exit 1
    }
}

if (-not $action) {
    Say "=== STEINS;GATE - traduction francaise ==="
    Say "Dossier : $game"
    Say "  1) Installer"
    Say "  2) Desinstaller"
    Say "  3) Etat"
    $choice = Read-Host "Choix [1-3]"
    switch ($choice) {
        '1' { $action = 'install' }
        '2' { $action = 'uninstall' }
        '3' { $action = 'status' }
        default { Err "Choix invalide."; exit 2 }
    }
}

switch ($action) {
    'install'   { if (-not (Do-Install $game))   { exit 1 } }
    'uninstall' { if (-not (Do-Uninstall $game)) { exit 1 } }
    'status'    { if (-not (Do-Status $game))    { exit 1 } }
}
exit 0
