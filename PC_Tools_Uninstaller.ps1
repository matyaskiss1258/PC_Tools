$ErrorActionPreference = 'Stop'
$installDir = Join-Path $env:LOCALAPPDATA 'Programs\PC Tools'
$stateDir = Join-Path $env:LOCALAPPDATA 'PC Tools'
$backupRoot = Join-Path $stateDir 'Backups'
$logDir = Join-Path $stateDir 'Logs'
$uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\PC Tools'
$script:logFile = Join-Path $logDir 'Uninstaller.log'
function Show-Header {
    Clear-Host
    Write-Host ''
    Write-Host '  ================================================================' -ForegroundColor DarkRed
    Write-Host '       TITAN QUANTUM MAINFRAME  //  PC TOOLS REMOVAL' -ForegroundColor Red
    Write-Host '  ================================================================' -ForegroundColor DarkRed
    Write-Host '       Bezpecne odebrani  |  Osobni soubory zustanou zachovany' -ForegroundColor Gray
    Write-Host ''
}
function Write-Log([string]$Message) {
    if (Test-Path -LiteralPath $logDir -PathType Container) { Add-Content -LiteralPath $script:logFile -Value ('[{0}] {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'),$Message) -Encoding UTF8 }
}
function Remove-PCtools([bool]$RemoveSavedData) {
    Show-Header
    Write-Host '  Odebiram aplikaci a jeji zastupce...' -ForegroundColor Yellow
    Write-Log 'Uninstall started'
    $failures = @()
    $notices = @()
    $desktop = [Environment]::GetFolderPath('Desktop')
    $startMenu = Join-Path ([Environment]::GetFolderPath('Programs')) 'PC Tools'
    foreach ($link in @((Join-Path $desktop 'PC Tools.lnk'),(Join-Path $startMenu 'PC Tools.lnk'),(Join-Path $startMenu 'PC Tools Setup.lnk'),(Join-Path $startMenu 'Uninstall PC Tools.lnk'))) {
        if (Test-Path -LiteralPath $link -PathType Leaf) {
            try { Remove-Item -LiteralPath $link -Force -ErrorAction Stop }
            catch { $failures += "Zastupce $link nebyl odstranen: $($_.Exception.Message)" }
        }
    }
    if (Test-Path -LiteralPath $startMenu -PathType Container) {
        try { [IO.Directory]::Delete($startMenu,$false) }
        catch { $notices += "Slozka nabidky Start zustala zachovana (obsahuje dalsi soubory): $startMenu" }
    }
    if (Test-Path -LiteralPath $uninstallKey) {
        try {
            $registeredInstall = (Get-ItemProperty -LiteralPath $uninstallKey -Name InstallLocation -ErrorAction Stop).InstallLocation
            if ($registeredInstall -and ([IO.Path]::GetFullPath($registeredInstall).TrimEnd('\') -ieq [IO.Path]::GetFullPath($installDir).TrimEnd('\'))) {
                Remove-Item -LiteralPath $uninstallKey -Recurse -Force -ErrorAction Stop
            } else {
                $notices += 'Zaznam odinstalace zustal zachovan, protoze jeho cesta neodpovida teto instalaci.'
            }
        } catch { $failures += "Registrace odinstalace nebyla odstranena: $($_.Exception.Message)" }
    }
    foreach ($file in @('PC_Tools.bat','PC_Tools_Installer.ps1','PC_Tools_Uninstaller.ps1','PC_Tools_Installer.bat','PC_Tools.ico')) {
        $path = Join-Path $installDir $file
        if (Test-Path -LiteralPath $path -PathType Leaf) {
            try { Remove-Item -LiteralPath $path -Force -ErrorAction Stop }
            catch { $failures += "Soubor $path nebyl odstranen: $($_.Exception.Message)" }
        }
    }
    if (Test-Path -LiteralPath $installDir -PathType Container) {
        try { [IO.Directory]::Delete($installDir,$false) }
        catch { $notices += "Instalacni slozka zustala zachovana, protoze obsahuje dalsi soubory: $installDir" }
    }
    if ($RemoveSavedData) {
        foreach ($folder in @($backupRoot,$logDir)) {
            if (Test-Path -LiteralPath $folder -PathType Container) {
                try { Remove-Item -LiteralPath $folder -Recurse -Force -ErrorAction Stop }
                catch { $failures += "Data $folder nebyla zcela odstranena: $($_.Exception.Message)" }
            }
        }
        if (Test-Path -LiteralPath $stateDir -PathType Container) {
            try { [IO.Directory]::Delete($stateDir,$false) }
            catch { $notices += "Slozka dat zustala zachovana, protoze obsahuje dalsi soubory: $stateDir" }
        }
    } else { Write-Host "  Zalohy a protokoly zustaly zachovany: $stateDir" -ForegroundColor Gray }
    Write-Host ''
    if ($failures.Count -eq 0) {
        Write-Host '  [OK] PC Tools bylo odebrano.' -ForegroundColor Green
    } else {
        Write-Host '  [VAROVANI] Odinstalace nebyla uplne dokoncena:' -ForegroundColor Red
        foreach ($failure in $failures) { Write-Host "  - $failure" -ForegroundColor Red }
    }
    foreach ($notice in $notices) { Write-Host "  [INFO] $notice" -ForegroundColor Yellow }
    Write-Host '  Osobni soubory a reporty nebyly smazany.' -ForegroundColor Gray
    if (-not $RemoveSavedData) { Write-Log 'Application removed; saved data preserved' }
    Read-Host '  Stisknete Enter pro zavreni'
}
$completed = $false
do {
    Show-Header
    Write-Host '  [1] Odebrat aplikaci (zachovat zalohy a protokoly)'
    Write-Host '  [2] Odebrat aplikaci a smazat jeji zalohy + protokoly'
    Write-Host '  [X] Zrusit'
    Write-Host ''
    $choice = Read-Host '  Vyberte moznost'
    switch ($choice.ToUpperInvariant()) {
        '1' { if ((Read-Host '  Potvrzeni: napiste ODEBRAT') -ceq 'ODEBRAT') { Remove-PCtools $false; $completed=$true; break }; Write-Host '  Potvrzeni nesouhlasi; nic nebylo zmeneno.' -ForegroundColor Yellow; Start-Sleep -Seconds 1 }
        '2' { Write-Host '  Zaloha a protokoly budou trvale smazany.' -ForegroundColor Red; if ((Read-Host '  Potvrzeni: napiste SMAZAT DATA') -ceq 'SMAZAT DATA') { Remove-PCtools $true; $completed=$true; break }; Write-Host '  Potvrzeni nesouhlasi; nic nebylo zmeneno.' -ForegroundColor Yellow; Start-Sleep -Seconds 1 }
        'X' { break }
        default { Write-Host '  Neplatna volba.' -ForegroundColor Red; Start-Sleep -Seconds 1 }
    }
} while (-not $completed -and $choice.ToUpperInvariant() -ne 'X')
