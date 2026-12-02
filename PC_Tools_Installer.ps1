$ErrorActionPreference = 'Stop'
$installDir = Join-Path $env:LOCALAPPDATA 'Programs\PC Tools'
$stateDir = Join-Path $env:LOCALAPPDATA 'PC Tools'
$logDir = Join-Path $stateDir 'Logs'
$backupRoot = Join-Path $stateDir 'Backups'
$stagingRoot = Join-Path $stateDir 'Staging'
$uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\PC Tools'
$packageVersion = '1.4'
$sourceFiles = @('PC_Tools.bat','PC_Tools_Installer.ps1','PC_Tools_Uninstaller.ps1','PC_Tools_Installer.bat','PC_Tools.ico')
$script:logFile = Join-Path $logDir 'Installer.log'

function Show-Header {
    Clear-Host
    Write-Host ''
    Write-Host '  ================================================================' -ForegroundColor DarkCyan
    Write-Host '       TITAN QUANTUM MAINFRAME  //  PC TOOLS SETUP' -ForegroundColor Cyan
    Write-Host '  ================================================================' -ForegroundColor DarkCyan
    Write-Host '       Uzivatelska instalace  |  Bez potreby opravneni spravce' -ForegroundColor Gray
    Write-Host ''
}

function Write-Log([string]$Message) {
    if (Test-Path -LiteralPath $logDir -PathType Container) {
        Add-Content -LiteralPath $script:logFile -Value ('[{0}] {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'),$Message) -Encoding UTF8
    }
}

function Get-MissingSourceFiles([string]$Directory) {
    $missing = @()
    foreach ($file in $sourceFiles) {
        $path = Join-Path $Directory $file
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { $missing += $file; continue }
        if ((Get-Item -LiteralPath $path).Length -le 0) { $missing += ($file + ' (prazdny)') }
    }
    return ,$missing
}

function Test-SourceDirectory([string]$Directory) {
    if ([string]::IsNullOrWhiteSpace($Directory) -or -not (Test-Path -LiteralPath $Directory -PathType Container)) { return $false }
    return ((Get-MissingSourceFiles $Directory).Count -eq 0)
}

function Get-PackageVersion([string]$Directory) {
    $versionScript = Join-Path $Directory 'PC_Tools_Installer.ps1'
    $text = Get-Content -LiteralPath $versionScript -Raw -ErrorAction Stop
    $pattern = '(?m)^\s*\$(?:packageVersion|version)\s*=\s*["'']([^"'']+)["'']'
    $match = [regex]::Match($text,$pattern)
    if (-not $match.Success) { throw "Verzi balicku nelze precist ze souboru $versionScript" }
    return $match.Groups[1].Value
}

function Select-SourceDirectory {
    $dialog = $null
    try {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
        $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
        $dialog.Description = 'Vyberte slozku noveho balicku PC Tools (musi obsahovat vsechny soubory instalace).'
        $dialog.ShowNewFolderButton = $false
        if ($dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { return $dialog.SelectedPath }
        return $null
    } catch {
        Write-Log "Folder picker unavailable: $($_.Exception.Message)"
        $manualPath = Read-Host '  Zadejte cestu ke slozce balicku (Enter = zrusit)'
        if ([string]::IsNullOrWhiteSpace($manualPath)) { return $null }
        return $manualPath.Trim().Trim('"')
    } finally {
        if ($dialog) { $dialog.Dispose() }
    }
}

function Resolve-PackageSource {
    $runningFrom = [IO.Path]::GetFullPath($PSScriptRoot).TrimEnd('\')
    $installedAt = [IO.Path]::GetFullPath($installDir).TrimEnd('\')
    if ($runningFrom -ine $installedAt -and (Test-SourceDirectory $runningFrom)) { return $runningFrom }

    Write-Host '  Vyberte slozku noveho instalacniho balicku.' -ForegroundColor Yellow
    Write-Host '  Nevybirajte nainstalovanou slozku; ta neobsahuje nove soubory.' -ForegroundColor Gray
    $selected = Select-SourceDirectory
    if ([string]::IsNullOrWhiteSpace($selected)) { return $null }
    $selected = [IO.Path]::GetFullPath($selected).TrimEnd('\')
    $missing = Get-MissingSourceFiles $selected
    if ($missing.Count -gt 0) { throw "Balicek je neuplny. Chybi: $($missing -join ', ')" }
    if ($selected -ieq $installedAt) { throw 'Jako zdroj byla vybrana nainstalovana kopie. Vyberte slozku noveho balicku.' }
    return $selected
}

function New-PCShortcut([string]$Path,[string]$Target,[string]$Arguments,[string]$Description,[string]$Icon) {
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($Path)
    $shortcut.TargetPath = $Target
    $shortcut.Arguments = $Arguments
    $shortcut.WorkingDirectory = $installDir
    $shortcut.Description = $Description
    $shortcut.IconLocation = $Icon + ',0'
    $shortcut.Save()
}

function Get-InstalledVersion {
    if (-not (Test-Path -LiteralPath $uninstallKey)) { return $null }
    $entry = Get-ItemProperty -LiteralPath $uninstallKey -Name DisplayVersion -ErrorAction SilentlyContinue
    if ($entry) { return [string]$entry.DisplayVersion }
    return $null
}

function Save-CurrentInstall([string[]]$ExistingFiles) {
    if (@($ExistingFiles).Count -eq 0) { return $null }
    New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null
    $backupDir = Join-Path $backupRoot (Get-Date -Format 'yyyyMMdd-HHmmss-fff')
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
    foreach ($file in $ExistingFiles) {
        Copy-Item -LiteralPath (Join-Path $installDir $file) -Destination (Join-Path $backupDir $file) -Force -ErrorAction Stop
    }
    $oldVersion = Get-InstalledVersion
    if ([string]::IsNullOrWhiteSpace($oldVersion)) { $oldVersion = 'unknown' }
    @("Created=$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')","InstalledVersion=$oldVersion","Files=$($ExistingFiles -join ',')") | Set-Content -LiteralPath (Join-Path $backupDir 'backup-info.txt') -Encoding UTF8
    Write-Log "Existing files backed up to $backupDir (version $oldVersion)"
    return $backupDir
}

function Restore-InstallSnapshot([string]$BackupDir,[string[]]$ExistingFiles) {
    foreach ($file in $sourceFiles) {
        $target = Join-Path $installDir $file
        if ($ExistingFiles -contains $file) {
            $snapshot = Join-Path $BackupDir $file
            if (-not (Test-Path -LiteralPath $snapshot -PathType Leaf)) { throw "V zaloze chybi puvodni soubor $file; automaticke vraceni neni mozne." }
            Copy-Item -LiteralPath $snapshot -Destination $target -Force -ErrorAction Stop
        } elseif (Test-Path -LiteralPath $target -PathType Leaf) {
            Remove-Item -LiteralPath $target -Force -ErrorAction Stop
        }
    }
}

function Deploy-Package([string]$SourceDirectory,[string]$PackageVersion) {
    $existingFiles = @($sourceFiles | Where-Object { Test-Path -LiteralPath (Join-Path $installDir $_) -PathType Leaf })
    $stageDir = Join-Path $stagingRoot ([guid]::NewGuid().ToString('N'))
    $backupDir = $null
    $deploymentStarted = $false
    New-Item -ItemType Directory -Path $stagingRoot -Force | Out-Null
    try {
        New-Item -ItemType Directory -Path $stageDir -Force | Out-Null
        foreach ($file in $sourceFiles) {
            Copy-Item -LiteralPath (Join-Path $SourceDirectory $file) -Destination (Join-Path $stageDir $file) -Force -ErrorAction Stop
        }
        $missing = Get-MissingSourceFiles $stageDir
        if ($missing.Count -gt 0) { throw "Priprava instalace selhala. Chybi: $($missing -join ', ')" }
        if ($existingFiles.Count -gt 0) { $backupDir = Save-CurrentInstall $existingFiles }

        New-Item -ItemType Directory -Path $installDir -Force | Out-Null
        $deploymentStarted = $true
        foreach ($file in $sourceFiles) {
            $stagedFile = Join-Path $stageDir $file
            $targetFile = Join-Path $installDir $file
            Copy-Item -LiteralPath $stagedFile -Destination $targetFile -Force -ErrorAction Stop
            if ((Get-Item -LiteralPath $stagedFile).Length -ne (Get-Item -LiteralPath $targetFile).Length) { throw "Kontrola kopie souboru $file selhala." }
            Write-Log "Deployed $file from $SourceDirectory"
        }
    } catch {
        $failure = $_.Exception.Message
        if ($deploymentStarted) {
            try {
                Restore-InstallSnapshot $backupDir $existingFiles
                Write-Log "Deployment failed and previous files were restored: $failure"
                throw "Instalace se nepodarila: $failure Predchozi soubory byly obnoveny."
            } catch {
                if ($_.Exception.Message -like 'Instalace se nepodarila:*') { throw }
                Write-Log "ROLLBACK ERROR: $($_.Exception.Message)"
                throw "Instalace selhala: $failure. Automaticke vraceni take selhalo: $($_.Exception.Message). Zaloha: $backupDir"
            }
        }
        throw "Instalaci se nepodarilo pripravit: $failure"
    } finally {
        if (Test-Path -LiteralPath $stageDir -PathType Container) {
            try { Remove-Item -LiteralPath $stageDir -Recurse -Force -ErrorAction Stop }
            catch { Write-Log "WARNING: Staging cleanup failed for ${stageDir}: $($_.Exception.Message)"; Write-Host "  [!] Docasne soubory zustaly ve slozce: $stageDir" -ForegroundColor Yellow }
        }
    }
    return $backupDir
}

function Register-Installation([string]$PackageVersion) {
    New-Item -Path $uninstallKey -Force | Out-Null
    $uninstallScript = Join-Path $installDir 'PC_Tools_Uninstaller.ps1'
    $installerScript = Join-Path $installDir 'PC_Tools_Installer.ps1'
    $uninstallCmd = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + $uninstallScript + '"'
    $modifyCmd = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + $installerScript + '"'
    $properties = @{
        DisplayName = 'PC Tools'
        DisplayVersion = $PackageVersion
        Publisher = 'Matyas Kiss'
        InstallLocation = $installDir
        DisplayIcon = (Join-Path $installDir 'PC_Tools.ico')
        UninstallString = $uninstallCmd
        ModifyPath = $modifyCmd
        NoModify = 0
        NoRepair = 0
        InstallDate = (Get-Date -Format 'yyyyMMdd')
    }
    foreach ($name in $properties.Keys) {
        $kind = if ($name -in @('NoModify','NoRepair')) { 'DWord' } else { 'String' }
        New-ItemProperty -Path $uninstallKey -Name $name -Value $properties[$name] -PropertyType $kind -Force | Out-Null
    }
}

function Create-Shortcuts([bool]$CreateDesktopShortcut) {
    $desktop = [Environment]::GetFolderPath('Desktop')
    $startMenu = Join-Path ([Environment]::GetFolderPath('Programs')) 'PC Tools'
    New-Item -ItemType Directory -Path $startMenu -Force | Out-Null
    $cmd = Join-Path $env:WINDIR 'System32\cmd.exe'
    $app = Join-Path $installDir 'PC_Tools.bat'
    $icon = Join-Path $installDir 'PC_Tools.ico'
    $installer = Join-Path $installDir 'PC_Tools_Installer.ps1'
    $uninstaller = Join-Path $installDir 'PC_Tools_Uninstaller.ps1'
    New-PCShortcut (Join-Path $startMenu 'PC Tools.lnk') $cmd ('/c ""' + $app + '""') 'Spustit TITAN PC Tools' $icon
    New-PCShortcut (Join-Path $startMenu 'PC Tools Setup.lnk') 'powershell.exe' ('-NoProfile -ExecutionPolicy Bypass -File "' + $installer + '"') 'Instalovat, aktualizovat nebo opravit PC Tools' $icon
    New-PCShortcut (Join-Path $startMenu 'Uninstall PC Tools.lnk') 'powershell.exe' ('-NoProfile -ExecutionPolicy Bypass -File "' + $uninstaller + '"') 'Odinstalovat PC Tools' $icon
    if ($CreateDesktopShortcut) { New-PCShortcut (Join-Path $desktop 'PC Tools.lnk') $cmd ('/c ""' + $app + '""') 'Spustit TITAN PC Tools' $icon }
}

function Install-OrRepair {
    Show-Header
    Write-Host '  Instalace / aktualizace / oprava PC Tools' -ForegroundColor Yellow
    Write-Host '  Balicek se nejprve overi a pripravi; pred prepisem vznikne casova zaloha.' -ForegroundColor Gray
    Write-Host '  Instalator nic nestahuje z internetu; pouzijte novy kompletni lokalni balicek.' -ForegroundColor Gray
    Write-Host '  Pred aktualizaci zavrete bezici aplikaci PC Tools.' -ForegroundColor Gray
    Write-Host ''
    $sourceDirectory = Resolve-PackageSource
    if ([string]::IsNullOrWhiteSpace($sourceDirectory)) { Write-Host '  Operace byla zrusena; instalace nebyla zmenena.' -ForegroundColor Yellow; return }
    $packageVersion = Get-PackageVersion $sourceDirectory
    $installedVersion = Get-InstalledVersion
    if ($installedVersion -and $installedVersion -ne $packageVersion) {
        Write-Host "  Aktualizace verze $installedVersion na $packageVersion" -ForegroundColor Cyan
    } elseif ($installedVersion) {
        Write-Host "  Oprava / preinstalace verze $packageVersion" -ForegroundColor Cyan
    } else {
        Write-Host "  Nova instalace verze $packageVersion" -ForegroundColor Cyan
    }
    Write-Host "  Zdroj: $sourceDirectory" -ForegroundColor Gray
    if ((Read-Host '  Pokracovat s touto instalaci? [A/n]') -match '^(n|ne)$') { Write-Host '  Operace zrusena; instalace nebyla zmenena.' -ForegroundColor Yellow; return }
    $desktopChoice = Read-Host '  Vytvorit nebo obnovit zastupce aplikace na plose? [A/n]'
    $createDesktopShortcut = $desktopChoice -notmatch '^(n|ne)$'

    $backupDir = Deploy-Package $sourceDirectory $packageVersion
    Create-Shortcuts $createDesktopShortcut
    Register-Installation $packageVersion
    Write-Log "PC Tools $packageVersion installed or repaired at $installDir"

    Show-Header
    Write-Host '  [OK] INSTALACE / AKTUALIZACE DOKONCENA' -ForegroundColor Green
    Write-Host "  Verze    : $packageVersion" -ForegroundColor White
    Write-Host "  Umisteni : $installDir" -ForegroundColor White
    Write-Host "  Zastupci : Nabidka Start$(if ($createDesktopShortcut) { ' + plocha' })" -ForegroundColor White
    if ($backupDir) { Write-Host "  Zaloha   : $backupDir" -ForegroundColor Yellow }
    Write-Host "  Protokol : $script:logFile" -ForegroundColor Gray
    Write-Host '  Instalator nevyzaduje prava spravce; UAC vyzadaji jen chranene akce aplikace.' -ForegroundColor Gray
    Write-Host ''
    if ((Read-Host '  Spustit PC Tools nyni? [a/N]') -match '^(a|ano)$') {
        $cmd = Join-Path $env:WINDIR 'System32\cmd.exe'
        $app = Join-Path $installDir 'PC_Tools.bat'
        Start-Process -FilePath $cmd -ArgumentList ('/c ""' + $app + '""') -WorkingDirectory $installDir
    }
}

function Show-InstallStatus {
    Show-Header
    $app = Join-Path $installDir 'PC_Tools.bat'
    $version = Get-InstalledVersion
    if (Test-Path -LiteralPath $app -PathType Leaf) {
        Write-Host '  [ONLINE] Hlavni soubor PC Tools je nainstalovan.' -ForegroundColor Green
        Write-Host "  Cesta : $app" -ForegroundColor White
        if ($version) { Write-Host "  Verze : $version" -ForegroundColor Gray } else { Write-Host '  Verze : nezjistena (chybi registrace instalace)' -ForegroundColor Yellow }
    } elseif (Test-Path -LiteralPath $installDir -PathType Container) {
        Write-Host '  [VAROVANI] Instalacni slozka existuje, ale hlavni aplikace chybi.' -ForegroundColor Yellow
        Write-Host '  Spustte opravu z uplneho instalacniho balicku.' -ForegroundColor Gray
    } else {
        Write-Host '  [OFFLINE] PC Tools neni nainstalovan.' -ForegroundColor Yellow
    }
    $backups = @()
    if (Test-Path -LiteralPath $backupRoot -PathType Container) { $backups = @(Get-ChildItem -LiteralPath $backupRoot -Directory | Sort-Object Name -Descending) }
    Write-Host "  Dostupne zalohy: $($backups.Count)" -ForegroundColor Gray
    if ($backups.Count -gt 0) { Write-Host "  Posledni zaloha: $($backups[0].Name)" -ForegroundColor Gray }
    Write-Host "  Protokol: $script:logFile" -ForegroundColor Gray
    Write-Host ''
    Read-Host '  Stisknete Enter pro navrat'
}

function Restore-Backup {
    Show-Header
    if (-not (Test-Path -LiteralPath $backupRoot -PathType Container)) { Write-Host '  Zatim nejsou dostupne zadne zalohy.' -ForegroundColor Yellow; Read-Host '  Stisknete Enter pro navrat'; return }
    $backups = @(Get-ChildItem -LiteralPath $backupRoot -Directory | Sort-Object Name -Descending)
    if ($backups.Count -eq 0) { Write-Host '  Zatim nejsou dostupne zadne zalohy.' -ForegroundColor Yellow; Read-Host '  Stisknete Enter pro navrat'; return }
    Write-Host '  Dostupne zalohy (nejnovejsi prvni):' -ForegroundColor Yellow
    for ($i=0; $i -lt $backups.Count; $i++) {
        $backupVersion = 'nezjistena'
        $versionFile = Join-Path $backups[$i].FullName 'PC_Tools_Installer.ps1'
        if (Test-Path -LiteralPath $versionFile -PathType Leaf) {
            try { $backupVersion = Get-PackageVersion $backups[$i].FullName } catch { $backupVersion = 'nezjistena' }
        }
        Write-Host ('  [{0}] {1}  |  verze {2}' -f ($i+1),$backups[$i].Name,$backupVersion)
    }
    $selection = Read-Host '  Cislo zalohy (Enter = zpet)'
    if ([string]::IsNullOrWhiteSpace($selection)) { return }
    $index = 0
    if (-not [int]::TryParse($selection,[ref]$index) -or $index -lt 1 -or $index -gt $backups.Count) { Write-Host '  Neplatna volba.' -ForegroundColor Red; Read-Host '  Stisknete Enter'; return }
    $backupDir = $backups[$index-1].FullName
    $missing = Get-MissingSourceFiles $backupDir
    if ($missing.Count -gt 0) { Write-Host "  Zaloha je neuplna; chybi: $($missing -join ', ')" -ForegroundColor Red; Read-Host '  Stisknete Enter'; return }
    $backupVersion = Get-PackageVersion $backupDir
    Write-Host "  Obnovi se verze $backupVersion z $backupDir" -ForegroundColor Yellow
    if ((Read-Host '  Potvrzeni: napiste OBNOVIT') -cne 'OBNOVIT') { Write-Host '  Obnova zrusena; nic nebylo zmeneno.' -ForegroundColor Gray; return }

    $currentBackup = Deploy-Package $backupDir $backupVersion
    Create-Shortcuts $false
    Register-Installation $backupVersion
    Write-Log "Restored PC Tools $backupVersion from $backupDir; previous files saved to $currentBackup"
    Write-Host '  [OK] Predchozi verze byla obnovena.' -ForegroundColor Green
    if ($currentBackup) { Write-Host "  Soucasna verze byla pred obnovou ulozena do: $currentBackup" -ForegroundColor Gray }
    Read-Host '  Stisknete Enter pro navrat'
}

try {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
    Write-Log "Setup started from $PSScriptRoot"
    do {
        Show-Header
        Write-Host '  Aktualizace zkopiruje soubory z vybraneho balicku; puvodni soubory zustanou v zaloze.' -ForegroundColor Gray
        Write-Host ''
        Write-Host '  [1] Instalovat / aktualizovat / opravit z balicku'
        Write-Host '  [2] Obnovit predchozi verzi ze zalohy'
        Write-Host '  [3] Zkontrolovat stav a dostupne zalohy'
        Write-Host '  [X] Ukoncit'
        Write-Host ''
        $choice = Read-Host '  Vyberte moznost'
        try {
            switch ($choice.ToUpperInvariant()) {
                '1' { Install-OrRepair }
                '2' { Restore-Backup }
                '3' { Show-InstallStatus }
                'X' { break }
                default { Write-Host '  Neplatna volba.' -ForegroundColor Red; Start-Sleep -Seconds 1 }
            }
        } catch {
            Write-Log "ERROR: $($_.Exception.Message)"
            Write-Host "  [CHYBA] $($_.Exception.Message)" -ForegroundColor Red
            Read-Host '  Stisknete Enter pro navrat do menu'
        }
    } while ($choice.ToUpperInvariant() -ne 'X')
    Write-Log 'Setup closed'
} catch {
    Write-Log "FATAL ERROR: $($_.Exception.Message)"
    Write-Host "  [CHYBA] $($_.Exception.Message)" -ForegroundColor Red
    Read-Host '  Stisknete Enter pro zavreni'
    exit 1
}
