::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAjk
::fBw5plQjdCyDJHCH+0wjFAtXWAuNMHj0D7YTiA==
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSjk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCyDJGyX8VAjFDZVWB2DAE+/Fb4I5/jH38mzrUIRR6w6YIq7
::YB416Ek+ZG8=
::
::
::978f952a14a936cc963da21a135fa983
:: TITAN QUANTUM MAINFRAME // PC TOOLS EDITION 2026
@echo off
chcp 65001 >nul
title TITAN QUANTUM MAINFRAME // PC TOOLS SUITE
mode con: cols=125 lines=45
color 07

if /i "%~1"=="--admin-action" (
    set "PC_TOOLS_ELEVATED_CHILD=1"
    for %%L in (nrm_cln_temp nrm_cln_wucache nrm_cln_sfc nrm_cln_dism rsk_cln_winsxs rsk_cln_vss rsk_cln_crashdumps rsk_cln_eventlogs net_renew net_winsock sec_def_scan sec_def_upd sec_fw_reset sec_killswitch pwr_uefi pwr_ult rsk_chk rsk_wures rsk_hosts rsk_fboot rsk_hib rsk_kill rsk_safe rsk_safe_cancel netscan_restorepoint accounts_admin_add accounts_admin_enable accounts_admin_disable accounts_spooler) do if /i "%~2"=="%%L" goto %%L
    echo [!] Neplatna privilegovana akce.
    pause
    exit /b 2
)
set "PC_TOOLS_ELEVATED_CHILD="
:: ========================================================
::  KRATKY TITAN STARTUP - SKUTECNE KROKY, ZADNE FALESNE TESTY
:: ========================================================
if defined PC_TOOLS_ELEVATED_CHILD exit /b 0
cls
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ^
    "$host.UI.RawUI.CursorVisible = $false;" ^
    "Clear-Host;" ^
    "Write-Host '';" ^
    "Write-Host '  >>> TITAN QUANTUM MAINFRAME // PC TOOLS STARTUP' -ForegroundColor Cyan;" ^
    "Write-Host '  ===============================================================' -ForegroundColor DarkGray;" ^
    "$steps = @('Priprava uzivatelske relace','Nacteni systemoveho prehledu','Nacteni hlavni nabidky');" ^
    "foreach ($step in $steps) { Write-Host ('  [>] ' + $step.PadRight(48,'.')) -ForegroundColor Gray -NoNewline; Start-Sleep -Milliseconds 180; Write-Host ' [OK]' -ForegroundColor Green };" ^
    "Write-Host ''; Write-Host '  Spoustim PC Tools...' -ForegroundColor Yellow;" ^
    "Start-Sleep -Milliseconds 250; $host.UI.RawUI.CursorVisible = $true;"
::  HLAVNI ROZCESTNIK (VYKRESLOVANY BEZPECNE PRES POWERSHELL)
:: ========================================================
:main_menu
color 07
cls
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue;" ^
    "$cpu = @(Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue)[0];" ^
    "$gpu = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)[0];" ^
    "$dsk = Get-CimInstance Win32_LogicalDisk -Filter 'DeviceID=''C:''';" ^
    "$up = if ($os -and $os.LastBootUpTime) { (Get-Date) - $os.LastBootUpTime } else { [TimeSpan]::Zero };" ^
    "$upStr = if ($os -and $os.LastBootUpTime) { '{0}d {1}h {2}m' -f $up.Days, $up.Hours, $up.Minutes } else { 'N/A' };" ^
    "$totRam = if ($os -and $os.TotalVisibleMemorySize) { [math]::Round($os.TotalVisibleMemorySize / 1MB, 1) } else { 0 };" ^
    "$freRam = if ($os -and $os.FreePhysicalMemory) { [math]::Round($os.FreePhysicalMemory / 1MB, 1) } else { 0 };" ^
    "$usedRamPct = if ($totRam -gt 0) { [math]::Round((($totRam - $freRam) / $totRam) * 100, 0) } else { 0 };" ^
    "$dFre = if ($dsk -and $dsk.FreeSpace -ne $null) { [math]::Round($dsk.FreeSpace / 1GB, 1) } else { 'N/A' };" ^
    "$dTot = if ($dsk -and $dsk.Size -ne $null) { [math]::Round($dsk.Size / 1GB, 1) } else { 'N/A' };" ^
    "$cName = if ($cpu -and $cpu.Name) { $cpu.Name.Trim() } else { 'N/A' };" ^
    "$gName = if ($gpu -and $gpu.Name) { $gpu.Name.Trim() } else { 'N/A' };" ^
    "$cLoad = if ($cpu -and $cpu.LoadPercentage -ne $null) { $cpu.LoadPercentage } else { 'N/A' };" ^
    "$now = Get-Date -Format 'dd.MM.yyyy HH:mm:ss'; $osArch = if ($os -and $os.OSArchitecture) { $os.OSArchitecture } else { 'N/A' }; $osBuild = if ($os -and $os.BuildNumber) { $os.BuildNumber } else { 'N/A' }; $pct = [char]37;" ^
    "Write-Host '';" ^
    "Write-Host '  ██████╗  ██████╗    ████████╗ ██████╗  ██████╗ ██╗     ███████╗' -ForegroundColor Cyan -NoNewline; Write-Host '   ╔══════════════════════════════════════════════════╗' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ██╔══██╗██╔════╝    ╚══██╔══╝██╔═══██╗██╔═══██╗██║     ██╔════╝' -ForegroundColor Cyan -NoNewline; Write-Host '   ║ ' -ForegroundColor DarkCyan -NoNewline; Write-Host 'TITAN QUANTUM MAINFRAME // PC TOOLS SUITE v8.4' -ForegroundColor Yellow -NoNewline; Write-Host '   ║' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ██████╔╝██║            ██║   ██║   ██║██║   ██║██║     ███████╗' -ForegroundColor Cyan -NoNewline; Write-Host '   ╠══════════════════════════════════════════════════╣' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ██╔═══╝ ██║            ██║   ██║   ██║██║   ██║██║     ╚════██║' -ForegroundColor Cyan -NoNewline; Write-Host ('   ║ STANICE: ' + $env:COMPUTERNAME.PadRight(15) + 'ARCH: ' + $osArch.PadRight(19) + '║') -ForegroundColor White;" ^
    "Write-Host '  ██║     ╚██████╗       ██║   ╚██████╔╝╚██████╔╝███████╗███████║' -ForegroundColor Cyan -NoNewline; Write-Host ('   ║ UPTIME:  ' + $upStr.PadRight(15) + 'BUILD: ' + $osBuild.PadRight(18) + '║') -ForegroundColor White;" ^
    "Write-Host '  ╚═╝      ╚═════╝       ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝╚══════╝' -ForegroundColor Cyan -NoNewline; Write-Host ('   ║ DATUM:   ' + $now.PadRight(40) + '║') -ForegroundColor Green;" ^
    "Write-Host '  ╔═════════════════════════════════════════════════════════════════╩══════════════════════════════════════════════════╣' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ║ ' -ForegroundColor DarkCyan -NoNewline; Write-Host '[CPU] ' -ForegroundColor Yellow -NoNewline; Write-Host ($cName + ' (Zatez: ' + $cLoad + $pct + ')').PadRight(109) -ForegroundColor White -NoNewline; Write-Host '║' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ║ ' -ForegroundColor DarkCyan -NoNewline; Write-Host '[GPU] ' -ForegroundColor Yellow -NoNewline; Write-Host $gName.PadRight(109) -ForegroundColor White -NoNewline; Write-Host '║' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ║ ' -ForegroundColor DarkCyan -NoNewline; Write-Host '[RAM] ' -ForegroundColor Yellow -NoNewline; Write-Host ('Volno: ' + $freRam + ' GB / Celkem: ' + $totRam + ' GB (Vyuzito: ' + $usedRamPct + $pct + ')').PadRight(52) -ForegroundColor Green -NoNewline; Write-Host '[DISK C:] ' -ForegroundColor Yellow -NoNewline; Write-Host ('Volno: ' + $dFre + ' GB / Celkem: ' + $dTot + ' GB').PadRight(47) -ForegroundColor Green -NoNewline; Write-Host '║' -ForegroundColor DarkCyan;" ^
    "Write-Host '  ╚════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝' -ForegroundColor DarkCyan;" ^
    "Write-Host '';" ^
    "Write-Host '   ╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗' -ForegroundColor DarkCyan;" ^
    "Write-Host '   SLOZKY FUNKCI - VYBERTE KATEGORII' -ForegroundColor Yellow;" ^
    "Write-Host '   [1] SIT A DIAGNOSTIKA                 Pripojeni, adaptery, lokalni sit a exporty' -ForegroundColor Cyan;" ^
    "Write-Host '   [2] CISTENI A OPRAVY WINDOWS           Temp, disk, cache, SFC/DISM a udrzba' -ForegroundColor Green;" ^
    "Write-Host '   [3] SYSTEM, HARDWARE A DIAGNOSTIKA     Hardware, systemove konzole a skryte nastroje' -ForegroundColor Cyan;" ^
    "Write-Host '   [4] BEZPECNOST A POKROCILE ZASAHY     Defender, firewall, audit a chranene opravy' -ForegroundColor Magenta;" ^
    "Write-Host '   [5] NAPAJENI A PROCESY                Uzamceni, restart, casovac a vykon' -ForegroundColor Yellow;" ^
    "Write-Host '   [6] UCTY A SLUZBY                     Uzivatelske ucty a systemove sluzby' -ForegroundColor White;" ^
    "Write-Host '   [7] SOFTWARE A AKTUALIZACE            Windows Update, aplikace a aktivace' -ForegroundColor Cyan;" ^
    "Write-Host '   ╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝' -ForegroundColor DarkCyan;" ^
    "Write-Host;" ^
    "Write-Host '  ══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════' -ForegroundColor DarkCyan;" ^
    "Write-Host '   [X] BEZPECNE UKONCIT TITAN MAINFRAME                          ' -ForegroundColor Red -NoNewline; Write-Host 'Vytvoril: Matyas Kiss // PC TOOLS EDITION 2026' -ForegroundColor Yellow;" ^
    "Write-Host '  ══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════' -ForegroundColor DarkCyan;"

echo.
choice /c 1234567X /n /m ">> OTEVRETE SLOZKU [1-7, X]: "
if errorlevel 8 goto konec
if errorlevel 7 goto menu_software
if errorlevel 6 goto menu_accounts_services
if errorlevel 5 goto menu_power
if errorlevel 4 goto folder_security
if errorlevel 3 goto folder_system
if errorlevel 2 goto menu_clean_unified
if errorlevel 1 goto folder_network
goto main_menu

:: ========================================================
::  SLOZKA 01: SIT A DIAGNOSTIKA
:: ========================================================
:folder_network
cls
color 0b
echo.
echo   ================================================================
echo    [SLOZKA 01] SIT A DIAGNOSTIKA
echo   ================================================================
echo.
echo    [A] Sitove testy, pripojeni a nastaveni
echo    [B] Lokalni sit, trasy, exporty a bod obnovy
echo.
echo    [Z] Zpet do slozek                       [X] Ukoncit
echo.
choice /c ABZX /n /m ">> Zvol podslozku: "
if errorlevel 4 goto konec
if errorlevel 3 goto main_menu
if errorlevel 2 goto menu_netscan
if errorlevel 1 goto menu_net
goto folder_network

:: ========================================================
::  SLOZKA 03: SYSTEM, HARDWARE A DIAGNOSTIKA
:: ========================================================
:folder_system
cls
color 0b
echo.
echo   ================================================================
echo    [SLOZKA 03] SYSTEM, HARDWARE A DIAGNOSTIKA
echo   ================================================================
echo.
echo    [A] Hardware a telemetrie
echo    [B] Systemove konzole a sprava Windows
echo    [C] Dalsi systemove diagnostiky
echo.
echo    [Z] Zpet do slozek                       [X] Ukoncit
echo.
choice /c ABCZX /n /m ">> Zvol podslozku: "
if errorlevel 5 goto konec
if errorlevel 4 goto main_menu
if errorlevel 3 goto menu_hidden
if errorlevel 2 goto menu_admin
if errorlevel 1 goto menu_hw
goto folder_system

:: ========================================================
::  SLOZKA 04: BEZPECNOST A POKROCILE ZASAHY
:: ========================================================
:folder_security
cls
color 0d
echo.
echo   ================================================================
echo    [SLOZKA 04] BEZPECNOST A POKROCILE ZASAHY
echo   ================================================================
echo.
echo    [A] Bezpecnostni centrum, Defender, firewall a audit
echo    [B] Chranene systemove opravy a pokrocile zasahy
echo.
echo    [Z] Zpet do slozek                       [X] Ukoncit
echo.
choice /c ABZX /n /m ">> Zvol podslozku: "
if errorlevel 4 goto konec
if errorlevel 3 goto main_menu
if errorlevel 2 goto menu_risky
if errorlevel 1 goto menu_sec
goto folder_security

:: ========================================================

:: ========================================================
::  MODUL 11: WINDOWS UPDATE A SPRAVA SOFTWARE
:: ========================================================
:menu_software
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 11] WINDOWS UPDATE, SOFTWARE A SYSTEMOVE NASTAVENI
echo   =======================================================================================================================
echo.
echo    [A] Otevrit nastaveni Windows Update
echo    [B] Zobrazit dostupne aktualizace aplikaci (winget)
echo    [C] Exportovat seznam nainstalovanych aplikaci na Plochu
echo    [D] Otevrit nastaveni nainstalovanych aplikaci
echo    [E] Zkontrolovat stav aktivace Windows
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEXZ /n /m ">> Zvol akci: "
if errorlevel 7 goto main_menu
if errorlevel 6 goto konec
if errorlevel 5 goto soft_activation
if errorlevel 4 goto soft_apps
if errorlevel 3 goto soft_export
if errorlevel 2 goto soft_winget
if errorlevel 1 goto soft_update

:soft_apps
call :open_windows_tool "Nainstalovane aplikace" "Otevre nastaveni aplikaci ve Windows." "Odebrani aplikace v nastaveni muze odstranit jeji data; tato aplikace nic sama neodebira." "ms-settings:appsfeatures"
if errorlevel 1 goto menu_software
goto menu_software

:soft_update
call :open_windows_tool "Windows Update" "Otevre nastaveni aktualizaci Windows." "Pouhe otevreni nic nemeni; stazeni a instalace se ridi volbami ve Windows." "ms-settings:windowsupdate"
if errorlevel 1 goto menu_software
goto menu_software

:soft_winget
cls
call :open_windows_tool "Prehled aktualizaci aplikaci" "Winget zobrazi dostupne aktualizace; samotny prikaz nic neinstaluje." "Pouze prehled. Instalace se neprovede."
if errorlevel 1 goto menu_software
where winget >nul 2>&1
if errorlevel 1 (
    echo Nastroj winget neni dostupny. Aktualizace aplikaci otevrite v Microsoft Store.
    start ms-windows-store:
    pause
    goto menu_software
)
echo Dostupne aktualizace (pouze prehled, nic se neinstaluje):
winget upgrade
pause
goto menu_software

:soft_export
cls
call :open_windows_tool "Export nainstalovanych aplikaci" "Ulozi seznam programu s verzi a vydavatelem do textoveho souboru na plochu." "Vytvori report, ktery muze obsahovat informace o instalovanem software."
if errorlevel 1 goto menu_software
set "SOFTWARE_REPORT=%USERPROFILE%\Desktop\nainstalovane_aplikace.txt"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$paths=@('HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'); Get-ItemProperty $paths -ErrorAction SilentlyContinue | Where-Object {$_.DisplayName} | Sort-Object DisplayName -Unique | Select-Object DisplayName,DisplayVersion,Publisher | Format-Table -AutoSize | Out-String -Width 240 | Set-Content -LiteralPath '%SOFTWARE_REPORT%' -Encoding UTF8"
if errorlevel 1 (
    echo [!] Export seznamu se nepodaril.
) else (
    echo [*] Seznam ulozen: %SOFTWARE_REPORT%
    start "" "%SOFTWARE_REPORT%"
)
pause
goto menu_software

:soft_activation
cls
call :open_windows_tool "Stav aktivace Windows" "Zobrazi informaci o aktivaci Windows." "Pouze cteni; stav aktivace se touto volbou nemeni."
if errorlevel 1 goto menu_software
cscript //nologo "%WINDIR%\System32\slmgr.vbs" /xpr
pause
goto menu_software

:: ========================================================
::  CENTRALNI BEZPECNOSTNI BRANA (5s ZAMEK + SEKVENCNI KOD ASDF)
:: ========================================================
:security_gate
echo.
powershell -NoProfile -Command "$cr=[char]13; for($i=5; $i -gt 0; $i--){ $b=('█'*$i)+('░'*(5-$i)); Write-Host ($cr + '  [BEZPECNOSTNI ZAMEK] Prectete si body vyse! [' + $b + '] Odpocet: ' + $i + ' s...   ') -ForegroundColor Yellow -NoNewline; Start-Sleep -Seconds 1 }; Write-Host ($cr + '  [BEZPECNOSTNI ZAMEK] [█████] Casovy zamek uvolnen. Vyplnte autorizaci!        ') -ForegroundColor Green"
echo.
set "auth_code="
set /p auth_code=">> Pro spusteni rizikove operace zadejte potvrzovaci sekvenci [ASDF] (nebo Enter pro zruseni): "
powershell.exe -NoProfile -Command "if ($env:auth_code -ieq 'ASDF') { exit 0 } else { exit 1 }"
if not errorlevel 1 (
    powershell -NoProfile -Command "Write-Host '  [OK] Potvrzovaci sekvence ASDF prijata. Pristup povolen!' -ForegroundColor Green"
    echo.
    exit /b 0
) else (
    powershell -NoProfile -Command "Write-Host '  [X] Neplatna sekvence! Operace byla zablokovana bezpecnostni branou.' -ForegroundColor Red"
    echo.
    pause
    exit /b 1
)

:: ========================================================
::  MODUL 02: SJEDNOCENE CENTRUM CISTENI PC
:: ========================================================
:menu_clean_unified
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0a
echo.
echo   =======================================================================================================================
echo    [MODUL 02] KOMPLETNI CENTRUM CISTENI A SANITACE SYSTEMU
echo   =======================================================================================================================
echo.
echo    --- [SEKCE A: BEZNE A BEZPECNE FUNKCE CISTENI] ------------------------------------------------------------------------
echo    [1] Vycistit uzivatelske a systemove slozky TEMP
echo    [2] Spustit systemoveho Pruvodce cistenim disku (cleanmgr.exe)
echo    [3] Odstranit docasnou mezipamet stazenych aktualizaci (SoftwareDistribution)
echo    [4] Okamzite vysypat Kos pro vsechny disky
echo    [5] Promazat vyrovnavaci pamet miniatur Exploreru (ThumbCache)
echo    [6] Vycistit cache pamet prohlizecu Microsoft Edge a Google Chrome
echo    [7] Kontrola a oprava integrity systemovych souboru (SFC /scannow)
echo    [8] Hloubkova kontrola a oprava obrazu Windows (DISM /RestoreHealth)
echo.
echo    --- [SEKCE B: RIZIKOVE ZASAHY - 5s ZAMEK + POTVRZOVACI SEKVENCE ASDF] -------------------------------------------------
echo    [A] Cisteni uloziste komponent WinSxS (DISM StartComponentCleanup /ResetBase)
echo    [B] Uplne odstraneni vsech stinovych kopii svazku VSS a bodu obnovy
echo    [C] Vymazani pametovych souboru havarie systemu (MEMORY.DMP a Minidump)
echo    [D] Hloubkove vymazani vsech protokolu udalosti Windows EventLog
echo    [E] Nasilny Reset mezipameti ikon (IconCache Purge a restart shellu)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c 12345678ABCDEXZ /n /m ">> Zvolte operaci cisteni: "
if errorlevel 15 goto main_menu
if errorlevel 14 goto konec
if errorlevel 13 goto rsk_cln_iconcache
if errorlevel 12 goto rsk_cln_eventlogs
if errorlevel 11 goto rsk_cln_crashdumps
if errorlevel 10 goto rsk_cln_vss
if errorlevel 9 goto rsk_cln_winsxs
if errorlevel 8 goto nrm_cln_dism
if errorlevel 7 goto nrm_cln_sfc
if errorlevel 6 goto nrm_cln_browser
if errorlevel 5 goto nrm_cln_thumbcache
if errorlevel 4 goto nrm_cln_recycle
if errorlevel 3 goto nrm_cln_wucache
if errorlevel 2 goto nrm_cln_cleanmgr
if errorlevel 1 goto nrm_cln_temp

:nrm_cln_temp
cls
echo =======================================================================================================================
echo POPIS OPERACE: Vycisteni docasnych slozek TEMP
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Projde slozku C:\Users\%USERNAME%\AppData\Local\Temp a smaze docasny balast aplikaci.
echo     - Projde systemovou slozku C:\Windows\Temp a odstrani nepotrebne instalacni soubory.
echo     - Preskoci soubory, ktere jsou prave pouzivany bezicimi programy.
echo =======================================================================================================================
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Prejete si provest vycisteni slozek TEMP? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_clean_unified
call :require_admin nrm_cln_temp
if errorlevel 1 goto menu_clean_unified
del /q /f /s "%temp%\*" 2>nul
del /q /f /s "C:\Windows\Temp\*" 2>nul
for /d %%p in ("%temp%\*") do rmdir "%%p" /s /q 2>nul
for /d %%p in ("C:\Windows\Temp\*") do rmdir "%%p" /s /q 2>nul
echo [*] Docasne slozky byly vycisteny.
pause & goto menu_clean_unified

:nrm_cln_cleanmgr
cls
echo =======================================================================================================================
echo POPIS OPERACE: Pruvodce vycistenim disku (cleanmgr.exe)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Otevre vestaveny graficky nastroj Windows pro uvolneni mista na disku C:.
echo     - Umozni bezpecne vybrat kategorie docasnych souboru ke smazani.
echo =======================================================================================================================
choice /c AN /m "Spustit Pruvodce vycistenim disku? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_clean_unified
start cleanmgr.exe & goto menu_clean_unified

:nrm_cln_wucache
cls
echo =======================================================================================================================
echo POPIS OPERACE: Vymazani mezipameti stazenych aktualizaci (SoftwareDistribution)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Docasne zastavi sluzby Windows Update (wuauserv) a BITS.
echo     - Vyprazdni slozku C:\Windows\SoftwareDistribution\Download s instalacnimi balicky aktualizaci.
echo     - Obnovi puvodni stav sluzeb, ktere bezely pred cistenim.
echo =======================================================================================================================
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Provest procisteni mezipameti aktualizaci? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_clean_unified
call :require_admin nrm_cln_wucache
if errorlevel 1 goto menu_clean_unified
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $failure=$null; $restartErrors=@(); $running=@(); try { $path=Join-Path $env:windir 'SoftwareDistribution\Download'; $services=@(Get-Service -Name @('wuauserv','bits') -ErrorAction Stop); $running=@($services | Where-Object {$_.Status -eq 'Running'} | Select-Object -ExpandProperty Name); foreach($service in $services){if($service.Status -eq 'Running'){Stop-Service -Name $service.Name -Force -ErrorAction Stop}}; if(Test-Path -LiteralPath $path){Get-ChildItem -LiteralPath $path -Force | Remove-Item -Recurse -Force -ErrorAction Stop} } catch {$failure=$_.Exception.Message} finally {foreach($name in $running){try {Start-Service -Name $name -ErrorAction Stop} catch {$restartErrors+=($name+': '+$_.Exception.Message)}}}; if($failure -or $restartErrors.Count){if($failure){[Console]::Error.WriteLine('Cache cleanup failed: '+$failure)}; foreach($e in $restartErrors){[Console]::Error.WriteLine('Service restart failed: '+$e)}; exit 1}"
if errorlevel 1 (
    echo [!] Cisteni cache nebo obnova sluzeb selhala. Zkontrolujte chybu vyse.
) else (
    echo [*] Cache byla vycistena; sluzby byly vraceny do puvodniho stavu.
)
pause & goto menu_clean_unified

:nrm_cln_recycle
cls
echo =======================================================================================================================
echo POPIS OPERACE: Okamzite vysypani Kose na vsech jednotkach
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Pomoci prikazu Clear-RecycleBin vyprazdni Kos na disku C: i vsech ostatních oddilech.
echo     - Odstranene soubory z Kose jiz nepujde jednoduse obnovit.
echo =======================================================================================================================
choice /c AN /m "Opravdu vysypat Kos pro vsechny disky? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_clean_unified
powershell -NoProfile -Command "try { Clear-RecycleBin -Force -ErrorAction Stop; exit 0 } catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
if errorlevel 1 (
    echo [!] Kos se nepodarilo zcela vysypat. Zkontrolujte chybu vyse.
) else (
    echo [*] Kos byl vysypan.
)
pause & goto menu_clean_unified

:nrm_cln_thumbcache
cls
echo =======================================================================================================================
echo POPIS OPERACE: Vymazani mezipameti miniatur Exploreru (ThumbCache)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Restartuje proces explorer.exe pro uvolneni zamku nad databazi miniatur.
echo     - Smaze soubory thumbcache_*.db ve slozce Exploreru.
echo     - Opravi rozbite nebo cerne nahledy obrazku a videi ve slozkach.
echo =======================================================================================================================
choice /c AN /m "Vycistit mezipamet miniatur? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_clean_unified
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $wasRunning=@(Get-Process -Name explorer -ErrorAction SilentlyContinue).Count -gt 0; $failure=$null; $restartFailure=$null; try {if($wasRunning){Stop-Process -Name explorer -Force -ErrorAction Stop}; $dir=Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'; if(Test-Path -LiteralPath $dir){$files=@(Get-ChildItem -LiteralPath $dir -Filter 'thumbcache_*.db' -File -ErrorAction Stop); foreach($file in $files){Remove-Item -LiteralPath $file.FullName -Force -ErrorAction Stop}} else {$files=@()}} catch {$failure=$_.Exception.Message} finally {if($wasRunning){try {Start-Process explorer.exe -ErrorAction Stop} catch {$restartFailure=$_.Exception.Message}}}; if($failure -or $restartFailure){if($failure){[Console]::Error.WriteLine('Thumbnail cache cleanup failed: '+$failure)}; if($restartFailure){[Console]::Error.WriteLine('Explorer restart failed: '+$restartFailure)}; exit 1}; if($files.Count -eq 0){Write-Host 'No thumbnail cache files found.'}"
if errorlevel 1 (
    echo [!] Cisteni miniatur nebo obnova Pruzkumnika selhala.
) else (
    echo [*] Cache miniatur byla vycistena nebo nebyla nalezena.
)
pause & goto menu_clean_unified

:nrm_cln_browser
cls
echo =======================================================================================================================
echo POPIS OPERACE: Vymazani docasne cache prohlizecu Edge a Chrome
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Ukonci bezici procesy msedge.exe a chrome.exe.
echo     - Odstrani docasnou slozku Cache v uzivatelskem profilu AppData.
echo     - Neodstrani ulozena hesla, zalozky ani historii prohlizeni.
echo =======================================================================================================================
choice /c AN /m "Vycistit cache prohlizecu Edge a Chrome? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_clean_unified
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $targets=@(@{Process='msedge';Path=(Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\Default\Cache')},@{Process='chrome';Path=(Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\Default\Cache')}); $failures=@(); $removed=0; foreach($target in $targets){try {Get-Process -Name $target.Process -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction Stop; if(Test-Path -LiteralPath $target.Path){Remove-Item -LiteralPath $target.Path -Recurse -Force -ErrorAction Stop; $removed++}} catch {$failures+=($target.Process+': '+$_.Exception.Message)}}; if($failures.Count){foreach($e in $failures){[Console]::Error.WriteLine($e)}; exit 1}; if($removed -eq 0){Write-Host 'No browser cache folders found.'}"
if errorlevel 1 (
    echo [!] Cache nektereho prohlizece nebyla bezpecne vycistena; podrobnosti jsou vyse.
) else (
    echo [*] Cache prohlizecu byla vycistena nebo nebyla nalezena.
)
pause & goto menu_clean_unified

:nrm_cln_sfc
cls
echo =======================================================================================================================
echo POPIS OPERACE: Kontrola integrity systemovych souboru (SFC /scannow)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Zkontroluje vsechny chranene knihovny a soubory Windows.
echo     - Pokud najde poskozeny soubor, automaticky jej nahradi zdravou kopii.
echo =======================================================================================================================
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Spustit kontrolu SFC /scannow? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_clean_unified
call :require_admin nrm_cln_sfc
if errorlevel 1 goto menu_clean_unified
sfc /scannow
pause & goto menu_clean_unified

:nrm_cln_dism
cls
echo =======================================================================================================================
echo POPIS OPERACE: Hloubkova oprava obrazu systemu (DISM /RestoreHealth)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Proveri systemove uloziste komponent Windows.
echo     - Stahne ze serveru Windows Update nahradu za pripadne poskozene soucasti jadra.
echo =======================================================================================================================
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Spustit opravu DISM /RestoreHealth? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_clean_unified
call :require_admin nrm_cln_dism
if errorlevel 1 goto menu_clean_unified
dism /online /cleanup-image /restorehealth
pause & goto menu_clean_unified

:: --- RIZIKOVE CISTICI FUNKCE (5s ZAMEK + SEKVENCE ASDF) ---

:rsk_cln_winsxs
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: CISTENI ULOZISTE KOMPONENT WINSXS (/ResetBase)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Spusti prikaz DISM /online /cleanup-image /startcomponentcleanup /resetbase.
echo     - Trvale odstrani vsechny predchozi verze aktualizovanych komponent ve slozce C:\Windows\WinSxS.
echo     - Uvolni na disku C: casto 4 GB az 15 GB mista.
echo.
echo   * Rizika a nasledky:
echo     - Operace je NENAVRATNA.
echo     - Po dokonceni jiz NEBUDE mozne odinstalovat zadnou dosud nainstalovanou aktualizaci Windows!
echo     - Proces vytizi procesor a disk na 5 az 20 minut.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_clean_unified
call :require_admin rsk_cln_winsxs
if errorlevel 1 goto menu_clean_unified
dism /online /cleanup-image /startcomponentcleanup /resetbase
pause & goto menu_clean_unified

:rsk_cln_vss
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: VYMAZANI VSECH STINOVYCH KOPII VSS A BODU OBNOVY
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Spusti prikaz vssadmin delete shadows /all /quiet.
echo     - Odstrani vsechny stinove kopie souboru na vsech discich.
echo     - Smaze veskere historicke body obnovy systemu Windows (System Restore Points).
echo.
echo   * Rizika a nasledky:
echo     - Prijdete o moznost vratit Windows zpet v case pri selhani aktualizaci nebo ovladacu.
echo     - Prijdete o historii predchozich verzi souboru.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_clean_unified
call :require_admin rsk_cln_vss
if errorlevel 1 goto menu_clean_unified
vssadmin delete shadows /all /quiet
if errorlevel 1 (
    echo [!] Odstraneni stinovych kopii selhalo. Zkontrolujte opravneni a vystup prikazu.
) else (
    echo [*] Vsechny stinove kopie byly odstraneny.
)
pause & goto menu_clean_unified

:rsk_cln_crashdumps
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: LIKVIDACE SOUBORU HAVARII SYSTEMU (CRASH DUMPS)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Smaze velky vypis pameti C:\Windows\MEMORY.DMP po modre obrazovce smrti (BSOD).
echo     - Smaze vsechny soubory v diagnosticke slozce C:\Windows\Minidump.
echo.
echo   * Rizika a nasledky:
echo     - Zpetne jiz nebude mozne analyzovat pricinu minulych padu systemu pres WinDbg/BlueScreenView.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_clean_unified
call :require_admin rsk_cln_crashdumps
if errorlevel 1 goto menu_clean_unified
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $removed=0; try {$memory=Join-Path $env:windir 'MEMORY.DMP'; if(Test-Path -LiteralPath $memory){Remove-Item -LiteralPath $memory -Force -ErrorAction Stop; $removed++}; $dir=Join-Path $env:windir 'Minidump'; if(Test-Path -LiteralPath $dir){$files=@(Get-ChildItem -LiteralPath $dir -File -Force -ErrorAction Stop); foreach($file in $files){Remove-Item -LiteralPath $file.FullName -Force -ErrorAction Stop; $removed++}}} catch {[Console]::Error.WriteLine('Crash dump cleanup failed: '+$_.Exception.Message); exit 1}; if($removed -eq 0){Write-Host 'No crash dump files found.'}"
if errorlevel 1 (
    echo [!] Havarijni vypisy se nepodarilo zcela odstranit.
) else (
    echo [*] Vypisy byly odstraneny nebo nebyly nalezeny.
)
pause & goto menu_clean_unified

:rsk_cln_eventlogs
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: UPLNE VYNULOVANI PROTOKOLU UDALOSTI WINDOWS EVENTLOG
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Nalezne vsechny systemove deniky (System, Application, Security, Setup).
echo     - Kompletni historii vsech protokolu udalosti vycisti na nulu.
echo.
echo   * Rizika a nasledky:
echo     - Nenavratne smaze historii chybovych hlasek, varovani a auditu prihlaseni.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_clean_unified
call :require_admin rsk_cln_eventlogs
if errorlevel 1 goto menu_clean_unified
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $failed=@(); try {$logs=@(Get-WinEvent -ListLog * -Force -ErrorAction Stop); foreach($log in $logs){try {Clear-WinEvent -LogName $log.LogName -ErrorAction Stop} catch {$failed+=($log.LogName+': '+$_.Exception.Message)}}} catch {$failed+=('Enumerating event logs: '+$_.Exception.Message)}; if($failed.Count){foreach($e in $failed){[Console]::Error.WriteLine($e)}; exit 1}"
if errorlevel 1 (
    echo [!] Nektere protokoly se nepodarilo vymazat; podrobnosti jsou vyse.
) else (
    echo [*] Protokoly EventLog byly vymazany.
)
pause & goto menu_clean_unified

:rsk_cln_iconcache
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: NASILNY REBUILD MEZIPAMETI IKON (ICONCACHE PURGE)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Nasilne ukonci proces explorer.exe (plocha a hlavni panel na chvili zmizi).
echo     - Odstrani databazi IconCache.db a soubory iconcache*.
echo     - Znovu spusti explorer.exe a pregeneruje ikony.
echo.
echo   * Rizika a nasledky:
echo     - Zavrou se vsechna otevrena okna Pruzkumnika souboru.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_clean_unified
taskkill /f /im explorer.exe >nul
del /f /q "%localappdata%\IconCache.db" 2>nul
del /f /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*" 2>nul
start explorer.exe
echo [*] Ikony byly obnoveny.
pause & goto menu_clean_unified

:: ========================================================
::  MODUL 01: SIT A PRIPOJENI
:: ========================================================
:menu_net
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 01] SIT A DIAGNOSTIKA PRIPOJENI
echo   =======================================================================================================================
echo.
echo    [A] Rychly Ping (Google 8.8.8.8)              [F] Zobrazit ulozena hesla k Wi-Fi sitim
echo    [B] Trvaly nepretrzity Ping                   [G] Prehled otevrenych portu a spojeni (Netstat)
echo    [C] Kompletni vypis adapteru (ipconfig /all)  [H] Trasovani cesty paketu (Traceroute 1.1.1.1)
echo    [D] Vycistit mezipamet DNS (flushdns)         [I] Test prekladu domen (Nslookup)
echo    [E] Obnova IP adresy z DHCP (Renew)           [J] Reset sitoveho zasobniku (Winsock Reset)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHIJXZ /n /m ">> Zvol akci: "
if errorlevel 12 goto main_menu
if errorlevel 11 goto konec
if errorlevel 10 goto net_winsock
if errorlevel 9 goto net_nslookup
if errorlevel 8 goto net_tracert
if errorlevel 7 goto net_ports
if errorlevel 6 goto net_wifi
if errorlevel 5 goto net_renew
if errorlevel 4 goto net_flushdns
if errorlevel 3 goto net_ipconfig
if errorlevel 2 goto net_ping_cont
if errorlevel 1 goto net_ping

:net_ping
cls
echo   * Co funkce dela: Odesle 4 testovaci ICMP pakety na server 8.8.8.8 a zmeri odezvu v ms.
choice /c AN /m "Spustit test Ping? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
ping 8.8.8.8 -n 4
pause & goto menu_net

:net_ping_cont
cls
echo   * Co funkce dela: Nepretrite testuje stabilitu pripojeni (ukonci se stiskem Ctrl+C).
choice /c AN /m "Spustit trvaly Ping? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
ping 8.8.8.8 -t
goto menu_net

:net_ipconfig
cls
echo   * Co funkce dela: Vypise IP adresy, MAC adresy, brany a DNS servery vsech adapteru.
choice /c AN /m "Zobrazit ipconfig /all? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
ipconfig /all
pause & goto menu_net

:net_flushdns
cls
echo   * Co funkce dela: Vymaze mezipamet DNS prekladu domen.
choice /c AN /m "Vycistit DNS cache? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
ipconfig /flushdns
pause & goto menu_net

:net_renew
cls
echo   * Co funkce dela: Uvolni stavajici IP adresu a vyzada si novou od DHCP routeru.
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Obnovit IP adresu z DHCP? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_net
call :require_admin net_renew
if errorlevel 1 goto menu_net
ipconfig /release >nul
ipconfig /renew
pause & goto menu_net

:net_wifi
cls
echo   * Co funkce dela: Vypise vsechny ulozene Wi-Fi site v PC vcetne jejich hesel v otevrenem textu.
echo   [!] Hesla budou viditelna na obrazovce. Pokracujte jen v soukromi.
choice /c AN /m "Zobrazit ulozena Wi-Fi hesla? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
set "wifi_confirm="
set /p wifi_confirm="Pro zobrazeni zadejte ZOBRAZIT: "
powershell.exe -NoProfile -Command "if ($env:wifi_confirm -ieq 'ZOBRAZIT') { exit 0 } else { exit 1 }"
if errorlevel 1 (
    echo Zobrazeni hesel bylo zruseno.
    pause
    goto menu_net
)
powershell -NoProfile -Command "netsh wlan show profiles | Select-String ':(.+)$' | ForEach-Object{ $n=$_.Matches.Groups[1].Value.Trim(); netsh wlan show profile name=$n key=clear } | Select-String 'SSID name|Key Content'"
pause & goto menu_net

:net_ports
cls
echo   * Co funkce dela: Zobrazi vsechna aktivni spojeni a otevrene porty.
choice /c AN /m "Zobrazit otevrene porty? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
netstat -ano | findstr /i "LISTENING ESTABLISHED"
pause & goto menu_net

:net_tracert
cls
echo   * Co funkce dela: Zobrazi vsechny smerovace (uzly) po ceste k serveru 1.1.1.1.
choice /c AN /m "Spustit Traceroute? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
tracert -d -h 15 1.1.1.1
pause & goto menu_net

:net_nslookup
cls
echo   * Co funkce dela: Otestuje funkcnost DNS serveru dotazem na google.com.
choice /c AN /m "Spustit Nslookup? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_net
nslookup www.google.com
pause & goto menu_net

:net_winsock
cls
echo   * Co funkce dela: Resetuje sitovy katalog Winsock a protokol TCP/IP do vychoziho stavu.
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Provest reset Winsock? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_net
call :require_admin net_winsock
if errorlevel 1 goto menu_net
netsh winsock reset
netsh int ip reset
pause & goto menu_net

:: ========================================================
::  MODUL 03: HARDWAROVY MONITOR A TELEMETRIE
:: ========================================================
:menu_hw
cls
color 0e
echo.
echo   =======================================================================================================================
echo    [MODUL 03] HARDWAROVY MONITOR A TELEMETRIE
echo   =======================================================================================================================
echo.
echo    [A] Zive vytizeni CPU a pameti RAM            [E] Detekce fyzickych modulu RAM ve slotech
echo    [B] Prehled zaplneni vsech pevnych disku      [F] Zjistit vyrobce desky a verzi BIOSu
echo    [C] Generovat detailni report baterie (HTML)  [G] Vypis graficke karty a videopameti VRAM
echo    [D] Informace o procesoru (jadra, takty)      [H] SMART diagnostika a zdravi disku
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHIXZ /n /m ">> Zvol akci: "
if errorlevel 10 goto main_menu
if errorlevel 9 goto konec
if errorlevel 8 goto hw_smart
if errorlevel 7 goto hw_gpu
if errorlevel 6 goto hw_mb
if errorlevel 5 goto hw_ram
if errorlevel 4 goto hw_cpu
if errorlevel 3 goto hw_bat
if errorlevel 2 goto hw_dsk
if errorlevel 1 goto hw_live

:hw_live
cls
echo   * Co funkce dela: Zmeri aktualni vytizeni procesoru a dostupnou operacni pamet RAM.
choice /c AN /m "Spustit mereni? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object LoadPercentage; Get-CimInstance Win32_OperatingSystem | Select-Object FreePhysicalMemory, TotalVisibleMemorySize"
pause & goto menu_hw

:hw_dsk
cls
echo   * Co funkce dela: Vypise vsechny pripojene disky, jejich kapacitu a volne misto.
choice /c AN /m "Zobrazit disky? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, VolumeName, FreeSpace, Size | Format-Table -AutoSize"
pause & goto menu_hw

:hw_bat
cls
echo   * Co funkce dela: Vygeneruje podrobny HTML report o kondici a opotrebeni baterie notebooku.
choice /c AN /m "Vygenerovat report baterie? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powercfg /batteryreport /output "%userprofile%\battery_report.html"
if exist "%userprofile%\battery_report.html" start "" "%userprofile%\battery_report.html"
pause & goto menu_hw

:hw_cpu
cls
echo   * Co funkce dela: Zobrazi pocet jader, logickych vlaken a frekvenci procesoru.
choice /c AN /m "Zobrazit detail CPU? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed | Format-List"
pause & goto menu_hw

:hw_ram
cls
echo   * Co funkce dela: Vypise osazene moduly RAM v jednotlivych slotech zakladni desky.
choice /c AN /m "Zobrazit moduly RAM? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_PhysicalMemory | Select-Object BankLabel, Capacity, Speed, Manufacturer, PartNumber | Format-Table -AutoSize"
pause & goto menu_hw

:hw_mb
cls
echo   * Co funkce dela: Vypise vyrobce, model zakladni desky a verzi BIOSu.
choice /c AN /m "Zobrazit info o desce a BIOSu? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer, Product, SerialNumber; Get-CimInstance Win32_BIOS | Select-Object SMBIOSBIOSVersion, ReleaseDate"
pause & goto menu_hw

:hw_gpu
cls
echo   * Co funkce dela: Vypise model grafickeho cipsetu a verzi ovladace.
choice /c AN /m "Zobrazit info o GPU? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion, VideoProcessor | Format-Table -AutoSize"
pause & goto menu_hw

:hw_smart
cls
echo   * Co funkce dela: Proveri SMART status vsech fyzickych disku.
choice /c AN /m "Zkontrolovat SMART stav disku? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_hw
powershell -NoProfile -Command "Get-CimInstance Win32_DiskDrive | Select-Object Model, Status, InterfaceType, Size | Format-Table -AutoSize"
pause & goto menu_hw

:: ========================================================
::  MODUL 04: SYSTEMOVE KONZOLE A SPRAVA
:: ========================================================
:menu_admin
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 04] POKROCILE SYSTEMOVE KONZOLE
echo   =======================================================================================================================
echo.
echo    [A] Spravce zarizeni (devmgmt.msc)            [F] Editor registru (regedit.exe)
echo    [B] Sprava disku a oddilu (diskmgmt.msc)      [G] Sledovani prostredku (resmon.exe)
echo    [C] Prohlizec udalosti a chyb (eventvwr.msc)  [H] Sledovani vykonu (perfmon.exe)
echo    [D] Spravce sluzeb (services.msc)             [I] Konfigurace systemu (msconfig)
echo    [E] Mistni zasady skupiny (gpedit.msc)        [J] Diagnostika DirectX (dxdiag)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHIJXZ /n /m ">> Zvol konzoli: "
if errorlevel 12 goto main_menu
if errorlevel 11 goto konec
if errorlevel 10 goto admin_dxdiag
if errorlevel 9 goto admin_msconfig
if errorlevel 8 goto admin_perfmon
if errorlevel 7 goto admin_resmon
if errorlevel 6 goto admin_regedit
if errorlevel 5 goto admin_gpedit
if errorlevel 4 goto admin_services
if errorlevel 3 goto admin_eventviewer
if errorlevel 2 goto admin_diskmgmt
if errorlevel 1 goto admin_devmgmt

:admin_devmgmt
call :open_windows_tool "Spravce zarizeni" "Zobrazi hardware a ovladace pocitace." "Zobrazeni nic nemeni. Aktualizace nebo odebrani zarizeni meni ovladace; Windows muze vyzadovat UAC." "devmgmt.msc"
goto menu_admin
:admin_diskmgmt
call :open_windows_tool "Sprava disku" "Zobrazi svazky a oddily disku." "Pouhe otevreni nic nemeni. Zmena oddilu nebo formatovani muze zpusobit ztratu dat a vyzaduje UAC." "diskmgmt.msc"
goto menu_admin
:admin_eventviewer
call :open_windows_tool "Prohlizec udalosti" "Zobrazi systemove a aplikacni protokoly Windows." "Pouhe prohlizeni je bez zmen; mazani protokolu muze byt nevratne a muze vyzadovat UAC." "eventvwr.msc"
goto menu_admin
:admin_services
call :open_windows_tool "Sprava sluzeb" "Zobrazi stav a konfiguraci sluzeb Windows." "Pouhe otevreni nic nemeni. Zmena nebo zastaveni sluzby ovlivni system a muze vyzadovat UAC." "services.msc"
goto menu_admin
:admin_gpedit
call :open_windows_tool "Mistni zasady skupiny" "Otevre editor mistnich zasad, pokud je dostupny ve vasem vydani Windows." "Zmena zasad ovlivni chovani Windows nebo aplikaci a muze vyzadovat UAC." "gpedit.msc"
goto menu_admin
:admin_regedit
call :open_windows_tool "Editor registru" "Otevre registr Windows pro rucni spravu nastaveni." "Zmeny registru mohou byt trvale a poskodit konfiguraci Windows; upravujte jen overene hodnoty. UAC muze byt vyzadovano." "regedit.exe"
goto menu_admin
:admin_resmon
call :open_windows_tool "Sledovani prostredku" "Zobrazi detailni vytizeni CPU, pameti, disku a site." "Pouze diagnostika; zadne zmeny systemu." "resmon.exe"
goto menu_admin
:admin_perfmon
call :open_windows_tool "Sledovani vykonu" "Otevre grafy vykonu a konfiguraci sberu dat." "Zobrazeni grafu nic nemeni. Zmeny sberu dat upravi diagnostickou konfiguraci." "perfmon.exe"
goto menu_admin
:admin_msconfig
call :open_windows_tool "Konfigurace systemu" "Otevre nastaveni spousteni a sluzeb Windows." "Zmeny spousteni mohou ovlivnit dalsi start Windows a vyzadovat restart; UAC muze byt vyzadovano." "msconfig.exe"
goto menu_admin
:admin_dxdiag
call :open_windows_tool "Diagnostika DirectX" "Zobrazi informace o DirectX, grafice a zvuku." "Pouze diagnostika; zadne zmeny systemu." "dxdiag.exe"
goto menu_admin

:: ========================================================
::  MODUL 05: BEZPECNOSTNI CENTRUM, AUDIT A DEFENDER
:: ========================================================
:menu_sec
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0d
echo.
echo   =======================================================================================================================
echo    [MODUL 05] BEZPECNOSTNI CENTRUM, DEFENDER A AUDIT INTEGRITY
echo   =======================================================================================================================
echo.
echo    [A] Zkontrolovat stav Defenderu               [F] Obnovit vychozi pravidla Firewallu
echo    [B] Rychly antivirovy sken Defenderu          [G] Vypis vsech uzivatelskych uctu
echo    [C] Aktualizovat virove definice              [H] Seznam clenu skupiny Administrators
echo    [D] Otevrit Centrum zabezpeceni Windows       [I] Audit otevrenych portu s procesy (PID)
echo    [E] Zobrazit profily brany Firewall           [J] Kontrola programu po spusteni (Autoruns)
echo    [K] Stav cipu TPM 2.0 a Secure Boot           [L] PANIC KILLSWITCH: Odpojit sitove adaptery
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHIJKLXZ /n /m ">> Zvol akci: "
if errorlevel 14 goto main_menu
if errorlevel 13 goto konec
if errorlevel 12 goto sec_killswitch
if errorlevel 11 goto sec_tpm
if errorlevel 10 goto sec_autoruns
if errorlevel 9 goto sec_ports
if errorlevel 8 goto sec_admins
if errorlevel 7 goto sec_users
if errorlevel 6 goto sec_fw_reset
if errorlevel 5 goto sec_fw_state
if errorlevel 4 goto sec_def_center
if errorlevel 3 goto sec_def_upd
if errorlevel 2 goto sec_def_scan
if errorlevel 1 goto sec_def_stat

:sec_def_stat
cls
echo   * Co funkce dela: Vypise stav real-time ochrany a stari virovych definic Defenderu.
choice /c AN /m "Zobrazit stav Defenderu? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_sec
powershell -NoProfile -Command "Get-MpComputerStatus | Select-Object AMServiceEnabled, AntispywareEnabled, RealTimeProtectionEnabled, AntivirusSignatureAge | Format-List"
pause & goto menu_sec

:sec_def_center
call :open_windows_tool "Centrum zabezpeceni Windows" "Otevre prehled zabezpeceni a stavu ochrany." "Pouhe otevreni nic nemeni. Zmeny ochrany se provadi az ve Windows a mohou vyzadovat UAC." "windowsdefender:"
goto menu_sec

:sec_def_scan
cls
echo   * Co funkce dela: Spusti rychlou antivirovou kontrolu pameti a spoustenych souboru.
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Spustit rychly sken? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_sec
call :require_admin sec_def_scan
if errorlevel 1 goto menu_sec
powershell -NoProfile -Command "Start-MpScan -ScanType QuickScan"
pause & goto menu_sec

:sec_def_upd
cls
echo   * Co funkce dela: Stahne nejnovejsi virove signatury ze serveru Microsoftu.
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Aktualizovat definice? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_sec
call :require_admin sec_def_upd
if errorlevel 1 goto menu_sec
powershell -NoProfile -Command "Update-MpSignature"
pause & goto menu_sec

:sec_fw_state
cls
call :open_windows_tool "Stav firewallu" "Zobrazi stav vsech profilu Windows Firewallu." "Pouze cteni; konfiguraci firewallu tato volba nemeni."
if errorlevel 1 goto menu_sec
netsh advfirewall show allprofiles state
pause & goto menu_sec

:sec_fw_reset
cls
echo   * Co funkce dela: Obnovi veskera pravidla Windows Firewallu do vychoziho stavu.
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Resetovat Firewall? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_sec
call :require_admin sec_fw_reset
if errorlevel 1 goto menu_sec
netsh advfirewall reset
pause & goto menu_sec

:sec_users
cls
call :open_windows_tool "Uzivatelske ucty" "Vypise lokalni uzivatelske ucty." "Pouze cteni; zadne zmeny systemu."
if errorlevel 1 goto menu_sec
net user
pause & goto menu_sec

:sec_admins
cls
call :open_windows_tool "Clenove skupiny Administrators" "Vypise uzivatele s mistnim opravnenim spravce." "Pouze cteni; zadne zmeny systemu."
if errorlevel 1 goto menu_sec
net localgroup administrators
pause & goto menu_sec

:sec_ports
cls
call :open_windows_tool "Audit naslouchajicich portu" "Zobrazi lokalni TCP porty a vlastnicke PID." "Pouze diagnostika; zadne zmeny systemu."
if errorlevel 1 goto menu_sec
choice /c AN /m "Spustit audit portu? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_sec
powershell -NoProfile -Command "Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess | Format-Table -AutoSize"
pause & goto menu_sec

:sec_autoruns
cls
echo   * Co funkce dela: Vypise polozky automaticky spoustene pri startu z registru Run.
choice /c AN /m "Zobrazit Autoruns v registru? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_sec
powershell -NoProfile -Command "Get-ItemProperty 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -ErrorAction SilentlyContinue | Format-List"
pause & goto menu_sec

:sec_tpm
cls
call :open_windows_tool "Stav TPM" "Zobrazi dostupnost a pripravenost TPM." "Pouze cteni; konfiguraci TPM tato volba nemeni."
if errorlevel 1 goto menu_sec
powershell -NoProfile -Command "Get-Tpm | Select-Object TpmPresent, TpmReady, TpmEnabled"
pause & goto menu_sec

:sec_killswitch
cls
color 0c
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: PANIC NETWORK KILLSWITCH (ODPOJENI VSECH SITOVYCH ADAPTERU)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Okamzite deaktivuje vsechny Ethernet i Wi-Fi sitove karty v pocitaci.
echo     - Odrizne pocitac od internetu i lokalni site (pro zapnuti pouzijte ncpa.cpl).
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_sec
call :require_admin sec_killswitch
if errorlevel 1 goto menu_sec
powershell -NoProfile -Command "Get-NetAdapter | Disable-NetAdapter -Confirm:$false"
pause & goto menu_sec

:: ========================================================
::  MODUL 06: NAPAJENI A PROCESY
:: ========================================================
:menu_power
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 06] NAPAJECI REZIMY A RIZENI PROCESU
echo   =======================================================================================================================
echo.
echo    [A] Zamknout obrazovku (Win + L)              [E] Restartovat primo do rozhrani UEFI / BIOS
echo    [B] Odhlasit aktualniho uzivatele             [F] TOP 10 procesu s nejvyssi spotrebou RAM
echo    [C] Okamzity restart pocitace                 [G] Aktivovat profil Spickovy vykon (Ultimate)
echo    [D] Okamzite vypnuti pocitace                 [H] Nastavit casovane vypnuti pocitace
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHIXZ /n /m ">> Zvol akci: "
if errorlevel 11 goto main_menu
if errorlevel 10 goto konec
if errorlevel 9 goto pwr_cancel
if errorlevel 8 goto pwr_timer
if errorlevel 7 goto pwr_ult
if errorlevel 6 goto pwr_top
if errorlevel 5 goto pwr_uefi
if errorlevel 4 goto pwr_off
if errorlevel 3 goto pwr_reb
if errorlevel 2 goto pwr_logoff
if errorlevel 1 goto pwr_lock

:pwr_lock
call :open_windows_tool "Zamknout obrazovku" "Uzamkne aktualni uzivatelskou relaci Windows." "Aplikace zustanou bezet; k navratu bude potreba prihlaseni."
rundll32.exe user32.dll,LockWorkStation
goto menu_power

:pwr_logoff
call :open_windows_tool "Odhlasit uzivatele" "Ukonci aktualni uzivatelskou relaci Windows." "Neulozena data mohou byt ztracena; ulozte praci pred odhlasenim."
shutdown /l
goto menu_power

:pwr_reb
echo [!] Windows se okamzite restartuje. Ulozte si otevrene soubory.
choice /c AN /m "Opravdu okamzite restartovat PC? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_power
shutdown /r /t 0 & goto menu_power

:pwr_off
echo [!] Windows se okamzite vypne. Ulozte si otevrene soubory.
choice /c AN /m "Opravdu okamzite vypnout PC? [A=Ano, N=Ne]: "
if errorlevel 2 goto menu_power
shutdown /s /t 0 & goto menu_power

:pwr_uefi
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Restart do UEFI / BIOS" "Naplánuje restart pocitace do rozhrani UEFI, pokud to zarizeni podporuje." "Ukonci bezici relaci a restartuje pocitac; predem ulozte praci. Akce vyzaduje UAC."
    if errorlevel 1 goto menu_power
)
if not defined PC_TOOLS_ELEVATED_CHILD choice /c AN /m "Restartovat primo do BIOS / UEFI? [A=Ano, N=Ne]: "
if not defined PC_TOOLS_ELEVATED_CHILD if errorlevel 2 goto menu_power
call :require_admin pwr_uefi
if errorlevel 1 goto menu_power
shutdown /r /fw /t 2 & goto menu_power

:pwr_top
cls
call :open_windows_tool "Nejvyssi spotreba pameti" "Zobrazi deset procesu s nejvetsi aktualni spotrebou RAM." "Pouze diagnostika; zadne zmeny systemu."
if errorlevel 1 goto menu_power
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 ProcessName, Id, WorkingSet64 | Format-Table -AutoSize"
pause & goto menu_power

:pwr_ult
cls
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Ultimate Performance" "Prida vestavene schema napajeni Spickovy vykon do seznamu planu." "Prida plan napajeni; nevybere ho automaticky. Vyzaduje spravce a UAC."
    if errorlevel 1 goto menu_power
)
call :require_admin pwr_ult
if errorlevel 1 goto menu_power
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
echo [*] Schema Spickovy vykon bylo pridano do napajecich planu.
pause & goto menu_power

:pwr_timer
cls
call :open_windows_tool "Casovane vypnuti" "Naplanovane vypne pocitac po zadanych minutach." "Pred potvrzenim zkontrolujte cas; neulozena prace muze byt ztracena. Plan lze zrusit volbou I."
if errorlevel 1 goto menu_power
set "minuty="
set /p minuty=">> Zadej pocet minut do vypnuti PC (1-5256000): "
if not defined minuty goto pwr_timer_invalid
powershell.exe -NoProfile -Command "$m=0; if(-not [int]::TryParse($env:minuty,[ref]$m) -or $m -lt 1 -or $m -gt 5256000){exit 2}; $p=Start-Process -FilePath (Join-Path $env:WINDIR 'System32\shutdown.exe') -ArgumentList @('/s','/t',[string]($m*60)) -Wait -PassThru; exit $p.ExitCode"
if errorlevel 1 goto pwr_timer_invalid
echo [*] Vypnuti bylo naplanovano. Pro zruseni pouzijte volbu I.
pause & goto menu_power

:pwr_timer_invalid
echo [!] Zadejte cele cislo v rozsahu 1 az 5256000 minut.
pause & goto pwr_timer

:pwr_cancel
cls
call :open_windows_tool "Zrusit casovane vypnuti" "Zrusi planovane vypnuti, pokud nejake existuje." "Zabrani pouze naplanovanemu vypnuti; bez jineho planu se nic nemeni."
if errorlevel 1 goto menu_power
shutdown /a
if errorlevel 1 (
    echo [!] Neni zadano zadne casovane vypnuti.
) else (
    echo [*] Casovane vypnuti bylo zruseno.
)
pause & goto menu_power
::  MODUL 07: SKRYTE SYSTEMOVE DIAGNOSTIKY
:: ========================================================
:menu_hidden
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 07] SKRYTE SYSTEMOVE DIAGNOSTIKY
echo   =======================================================================================================================
echo.
echo    [A] Zaznamnik kroku pro reseni potizi (psr.exe)
echo    [B] Diagnostika pameti RAM pri bootu (mdsched.exe)
echo    [C] Kontrola digitalnich podpisu ovladacu (sigverif.exe)
echo    [D] Rozsirene informace o systemu (msinfo32.exe)
echo    [E] Nastroj pro odebrani skodliveho softwaru (mrt.exe)
echo    [F] Kalibrace barev displeje (dccw.exe)
echo    [G] Sitova pripojeni adapteru (ncpa.cpl)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGXZ /n /m ">> Zvol nastroj: "
if errorlevel 9 goto main_menu
if errorlevel 8 goto konec
if errorlevel 7 goto hidden_ncpa
if errorlevel 6 goto hidden_dccw
if errorlevel 5 goto hidden_mrt
if errorlevel 4 goto hidden_msinfo
if errorlevel 3 goto hidden_sigverif
if errorlevel 2 goto hidden_mdsched
if errorlevel 1 goto hidden_psr

:hidden_psr
call :open_windows_tool "Zaznamnik kroku" "Umoznuje zachytit kroky pri reseni problemu, vcetne obrazovek." "Zaznam se uklada jako report a muze obsahovat osobni nebo citlive udaje; pred sdilenim ho zkontrolujte." "psr.exe"
goto menu_hidden
:hidden_mdsched
call :open_windows_tool "Diagnostika pameti" "Naplanuje test RAM pri dalsim spusteni pocitace." "Test muze vyzadovat restart a docasne prerusi praci; ulozte otevrene soubory." "mdsched.exe"
goto menu_hidden
:hidden_sigverif
call :open_windows_tool "Overeni podpisu ovladacu" "Proveri digitalni podpisy ovladacu Windows." "Pouze diagnostika; zadne zmeny systemu." "sigverif.exe"
goto menu_hidden
:hidden_msinfo
call :open_windows_tool "Informace o systemu" "Zobrazi hardware, ovladace a konfiguraci Windows." "Pouze diagnostika; report muze obsahovat identifikacni udaje o pocitaci." "msinfo32.exe"
goto menu_hidden
:hidden_mrt
call :open_windows_tool "Nastroj pro odebrani skodliveho softwaru" "Otevre vestaveny Microsoft Windows Malicious Software Removal Tool." "Pokud nastroj najde skodlivy software, muze jej odstranit; rozsah skenu a nalezy potvrdi Windows." "mrt.exe"
goto menu_hidden
:hidden_dccw
call :open_windows_tool "Kalibrace barev" "Otevre pruvodce nastavenim zobrazeni a barev monitoru." "Ulozena kalibrace zmeni vzhled barev pro aktualni uzivatelsky profil; lze ji znovu upravit." "dccw.exe"
goto menu_hidden
:hidden_ncpa
call :open_windows_tool "Sitova pripojeni" "Zobrazi sitove adaptery a jejich nastaveni." "Pouhe otevreni nic nemeni. Vypnuti adapteru nebo zmena konfigurace muze odpojit pocitac od site." "ncpa.cpl"
goto menu_hidden

:: ========================================================
::  MODUL 08: RIZIKOVE ZASAHY DO JADRA (5s ZAMEK + SEKVENCE ASDF)
:: ========================================================
:menu_risky
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0c
echo.
echo   =======================================================================================================================
echo    [MODUL 08] RIZIKOVE SYSTEMOVE ZASAHY DO JADRA (5s ZAMEK + POTVRZOVACI SEKVENCE ASDF)
echo   =======================================================================================================================
echo.
echo    [A] Hloubkova oprava vadnych sektoru disku (chkdsk C: /f /r)
echo    [B] Uplny reset Windows Update (prejmenovani SoftwareDistribution a Catroot2)
echo    [C] Obnova cisteho souboru HOSTS do tovarniho stavu
echo    [D] Vypnuti rezimu Rychleho spusteni (Fast Startup)
echo    [E] Vypnuti hibernace (powercfg -h off - uvolni gigabajty na C:)
echo    [F] Tvrde ukonceni vsech zamrzlych programu (taskkill not responding)
echo    [G] Restart pocitace primo do Nouzoveho rezimu (SafeBoot)
echo    [H] Zrusit trvale nastaveni SafeBoot (navrat do bezneho startu)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEFGHXZ /n /m ">> Zvol operaci: "
if errorlevel 10 goto main_menu
if errorlevel 9 goto konec
if errorlevel 8 goto rsk_safe_cancel
if errorlevel 7 goto rsk_safe
if errorlevel 6 goto rsk_kill
if errorlevel 5 goto rsk_hib
if errorlevel 4 goto rsk_fboot
if errorlevel 3 goto rsk_hosts
if errorlevel 2 goto rsk_wures
if errorlevel 1 goto rsk_chk

:rsk_chk
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: HLOUBKOVA KONTROLA SEKTORU DISKU (CHKDSK /F /R)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Naplanuje kontrolu souboroveho systemu a fyzickych sektoru disku C: pri pristim restartu.
echo     - Kontrola muze trvat desitky minut az nekolik hodin podle velikosti disku.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_chk
if errorlevel 1 goto menu_risky
echo y | chkdsk C: /f /r
pause & goto menu_risky

:rsk_wures
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: KOMPLETNI RESET KOMPONENT WINDOWS UPDATE
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Zastavi sluzby aktualizaci a prejmenuje slozky SoftwareDistribution a Catroot2.
echo     - Vymaze historii stazenych aktualizaci (system si katalog vytvori znovu).
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_wures
if errorlevel 1 goto menu_risky
set "WURES_FAILED=0"
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1
ren C:\Windows\SoftwareDistribution SoftwareDistribution.old 2>nul
if errorlevel 1 set "WURES_FAILED=1"
ren C:\Windows\System32\catroot2 catroot2.old 2>nul
if errorlevel 1 set "WURES_FAILED=1"
net start wuauserv >nul 2>&1
if errorlevel 1 set "WURES_FAILED=1"
net start cryptSvc >nul 2>&1
if errorlevel 1 set "WURES_FAILED=1"
net start bits >nul 2>&1
if errorlevel 1 set "WURES_FAILED=1"
net start msiserver >nul 2>&1
if errorlevel 1 set "WURES_FAILED=1"
if "%WURES_FAILED%"=="0" (
    echo [*] Reset Windows Update byl dokoncen.
) else (
    echo [!] Reset Windows Update nebyl uplny. Overte stav slozek a sluzeb; slozky .old ponechte jako zalohu.
)
set "WURES_FAILED="
pause & goto menu_risky

:rsk_hosts
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: OBNOVA SOUBORU HOSTS DO TOVARNIHO STAVU
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Prepise soubor C:\Windows\System32\drivers\etc\hosts cistou vychozi sablonou.
echo     - Smaze veskera vlastni presmerovani IP adres a blokace domen.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_hosts
if errorlevel 1 goto menu_risky
set "HOSTS_FILE=%windir%\System32\drivers\etc\hosts"
set "HOSTS_BACKUP=%windir%\System32\drivers\etc\hosts.pc_tools_%RANDOM%.bak"
copy /y "%HOSTS_FILE%" "%HOSTS_BACKUP%" >nul
if errorlevel 1 (
    echo [!] Zaloha hosts se nepodarila; puvodni soubor nebyl zmenen.
    pause
    goto menu_risky
)
(
echo # Default Microsoft hosts file
echo 127.0.0.1       localhost
echo ::1             localhost
) > "%HOSTS_FILE%"
if errorlevel 1 (
    echo [!] Obnova hosts se nepodarila. Zaloha: %HOSTS_BACKUP%
) else (
    echo [*] Hosts byl obnoven. Zaloha: %HOSTS_BACKUP%
)
pause & goto menu_risky

:rsk_fboot
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: VYPNUTI RYCHLEHO SPUSTENI (FAST STARTUP)
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Nastavi hodnotu HiberbootEnabled v registru na 0.
echo     - Zajisti, ze pri vypnuti pocitace dojde k plnemu ukonceni jadra.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_fboot
if errorlevel 1 goto menu_risky
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f
pause & goto menu_risky

:rsk_hib
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: VYPNUTI HIBERNACE A SMAZANI HIBERFIL.SYS
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Vypne rezim hlubokeho spanku (hibernace) a smaze soubor hiberfil.sys.
echo     - Uvolni na disku C: nekolik GB mista.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_hib
if errorlevel 1 goto menu_risky
powercfg -h off
pause & goto menu_risky

:rsk_kill
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: TVRDE UKONCENI ZAMRZLYCH PROCESU
echo =======================================================================================================================
echo   * Co funkce provede:
echo     - Nasilne ukonci vsechny aplikace, ktere maji status Not Responding.
echo     - Neulozena data v zamrzlych aplikacich budou ztracena.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_kill
if errorlevel 1 goto menu_risky
taskkill /f /fi "status eq not responding"
pause & goto menu_risky

:rsk_safe
cls
echo =======================================================================================================================
echo   [!] RIZIKOVY ZASAH: NASTAVENI NOUZOVEHO REZIMU (SAFEBOOT)
echo =======================================================================================================================
echo   * Nastavi SafeBoot a po potvrzeni naplanuje restart za 15 sekund.
echo   * Pokud restart odmitnete, nastaveni SafeBoot se automaticky zrusi.
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_safe
if errorlevel 1 goto menu_risky
bcdedit /set {current} safeboot minimal
if errorlevel 1 (
    echo [!] SafeBoot se nepodarilo nastavit.
    pause
    goto menu_risky
)
choice /c AN /m "Restartovat nyni do Nouzoveho rezimu? [A=Ano, N=Ne]: "
if errorlevel 2 (
    bcdedit /deletevalue {current} safeboot >nul 2>&1
    if errorlevel 1 (
        echo [!] Restart zrusen, ale SafeBoot se nepodarilo odstranit. Pouzijte volbu H pred restartem.
    ) else (
        echo [*] Restart zrusen a nastaveni SafeBoot bylo vraceno.
    )
    pause
    goto menu_risky
)
shutdown /r /t 15 /c "PC Tools: restart do Nouzoveho rezimu"
if errorlevel 1 (
    bcdedit /deletevalue {current} safeboot >nul 2>&1
    if errorlevel 1 (
        echo [!] Restart se nepodarilo naplanovat a SafeBoot zustal nastaven. Pred restartem pouzijte volbu H.
    ) else (
        echo [!] Restart se nepodarilo naplanovat; nastaveni SafeBoot bylo zruseno.
    )
    pause
)
goto menu_risky

:rsk_safe_cancel
cls
echo =======================================================================================================================
echo   ZRUSENI TRVALEHO NASTAVENI SAFEBOOT
echo =======================================================================================================================
call :security_gate
if errorlevel 1 goto menu_risky
call :require_admin rsk_safe_cancel
if errorlevel 1 goto menu_risky
bcdedit /deletevalue {current} safeboot
if errorlevel 1 (
    echo [!] Nastaveni SafeBoot nebylo nalezeno nebo se nepodarilo zrusit.
) else (
    echo [*] SafeBoot byl zrusen. Windows pri dalsim startu nabehne bezne.
)
pause & goto menu_risky
::  MODUL 09: SITOVY SCANNER A EXPORTY
:: ========================================================
:menu_netscan
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 09] SITOVY SCANNER, ZALOHY A EXPORTY
echo   =======================================================================================================================
echo.
echo    [A] Sken lokalni site (ARP tabulka zarizeni)
echo    [B] Vypis aktivnich sitovych tras (route print)
echo    [C] Vytvorit systemovy Bod obnovy Windows
echo    [D] Exportovat bezici procesy do 'procesy.txt' na Plochu
echo    [E] Exportovat sitovou konfiguraci do 'sit_info.txt' na Plochu
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEXZ /n /m ">> Zvol akci: "
if errorlevel 7 goto main_menu
if errorlevel 6 goto konec
if errorlevel 5 goto netscan_export_config
if errorlevel 4 goto netscan_export_processes
if errorlevel 3 goto netscan_restorepoint
if errorlevel 2 goto netscan_routes
if errorlevel 1 goto netscan_arp

:netscan_arp
call :open_windows_tool "ARP tabulka" "Zobrazi lokalni IP adresy a odpovidajici MAC adresy zarizeni." "Pouze cteni; vypis se tyka lokalni site."
if errorlevel 1 goto menu_netscan
arp -a
pause & goto menu_netscan

:netscan_routes
call :open_windows_tool "Sitove trasy" "Zobrazi aktivni IPv4 sitove trasy." "Pouze cteni; sitovou konfiguraci tato volba nemeni."
if errorlevel 1 goto menu_netscan
route print -4
pause & goto menu_netscan

:netscan_export_processes
call :open_windows_tool "Export bezicich procesu" "Ulozi seznam bezicich procesu a jejich podrobnosti na plochu." "Vytvori report, ktery muze obsahovat nazvy soukromych aplikaci a uzivatelske udaje."
if errorlevel 1 goto menu_netscan
tasklist /v > "%userprofile%\Desktop\procesy.txt"
if errorlevel 1 (
    echo [!] Export procesu se nepodaril.
) else (
    echo [*] Seznam procesu byl ulozen na plochu.
)
pause & goto menu_netscan

:netscan_export_config
call :open_windows_tool "Export sitove konfigurace" "Ulozi vypis adapteru, IP adres a DNS nastaveni na plochu." "Vytvori report se sitovymi udaji; pred sdilenim zkontrolujte obsah."
if errorlevel 1 goto menu_netscan
ipconfig /all > "%userprofile%\Desktop\sit_info.txt"
if errorlevel 1 (
    echo [!] Export sitove konfigurace se nepodaril.
) else (
    echo [*] Sitova konfigurace byla ulozena na plochu.
)
pause & goto menu_netscan

:netscan_restorepoint
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Bod obnoveni Windows" "Pokusí se vytvorit bod obnoveni s popisem Titan Backup." "Zmeni data System Restore; Windows muze vytvoreni odmitnout, pokud je ochrana systemu vypnuta. Vyžaduje UAC."
    if errorlevel 1 goto menu_netscan
)
call :require_admin netscan_restorepoint
if errorlevel 1 goto menu_netscan
powershell -NoProfile -Command "Checkpoint-Computer -Description 'Titan Backup' -RestorePointType 'MODIFY_SETTINGS'"
pause & goto menu_netscan

:: ========================================================
::  MODUL 10: SPRAVA UCTU A SLUZEB
:: ========================================================
:menu_accounts_services
if defined PC_TOOLS_ELEVATED_CHILD goto konec
cls
color 0b
echo.
echo   =======================================================================================================================
echo    [MODUL 10] SPRAVA UZIVATELSKYCH UCTU A KLICOVYCH SLUZEB
echo   =======================================================================================================================
echo.
echo    [A] Vytvorit novy lokalni administratorsky ucet
echo    [B] Povolit vestaveny administratorsky ucet (Administrator)
echo    [C] Zakazat vestaveny administratorsky ucet (Administrator)
echo    [D] Restartovat proces Pruzkumnika Windows (explorer.exe)
echo    [E] Restartovat sluzbu tiskoveho subsystemu (Spooler tisku)
echo.
echo   =======================================================================================================================
echo    [Z] Zpet do hlavniho menu                     [X] Ukoncit
echo   =======================================================================================================================
echo.
choice /c ABCDEXZ /n /m ">> Zvol akci: "
if errorlevel 7 goto main_menu
if errorlevel 6 goto konec
if errorlevel 5 goto accounts_spooler
if errorlevel 4 goto accounts_explorer
if errorlevel 3 goto accounts_admin_disable
if errorlevel 2 goto accounts_admin_enable
if errorlevel 1 goto accounts_admin_add

:accounts_admin_add
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Novy lokalni spravce" "Vytvori lokalni uzivatelsky ucet a prida ho do skupiny Administrators." "Ucet ziska prava spravce; pouzijte silne heslo a jen duveryhodne jmeno. Vyžaduje UAC."
    if errorlevel 1 goto menu_accounts_services
)
call :require_admin accounts_admin_add
if errorlevel 1 goto menu_accounts_services
cls
set "novy_user="
set /p novy_user=">> Zadej jmeno uctu (1-20 znaku; pismena, cisla, mezera, tecka, _ nebo -): "
if not defined novy_user (
    pause
    goto menu_accounts_services
)
powershell.exe -NoProfile -Command "if ($env:novy_user -cmatch '^[A-Za-z0-9][A-Za-z0-9._ -]{0,19}$') { exit 0 } else { exit 1 }"
if errorlevel 1 (
    echo [!] Neplatne jmeno. Zacnete pismenem nebo cislem a pouzijte pouze povolene znaky.
    pause
    goto menu_accounts_services
)
echo Heslo zadate skryte v nasledujicim systemovem dialogu.
net user "%novy_user%" * /add
if errorlevel 1 (
    echo [!] Ucet nebyl vytvoren. Zkontrolujte udaje a zkuste to znovu.
) else (
    net localgroup administrators "%novy_user%" /add
    if errorlevel 1 (
        echo [!] Ucet existuje, ale nebyl pridan do skupiny Administrators; nema prava spravce.
    ) else (
        echo [*] Ucet byl vytvoren a pridan do skupiny Administrators.
    )
)
pause & goto menu_accounts_services

:accounts_admin_enable
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Povolit ucet Administrator" "Aktivuje vestaveny ucet Administrator ve Windows." "Zpristupni ucet s vysokymi opravnenimi. Povolujte jej jen docasne a zabezpecte heslem. Vyžaduje UAC."
    if errorlevel 1 goto menu_accounts_services
)
call :require_admin accounts_admin_enable
if errorlevel 1 goto menu_accounts_services
net user Administrator /active:yes
pause & goto menu_accounts_services

:accounts_admin_disable
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Zakazat ucet Administrator" "Deaktivuje vestaveny ucet Administrator." "Ucet se nebude moci prihlasit. Nezakazujte ho, pokud je to vas jediny pristupny spravcovsky ucet. Vyžaduje UAC."
    if errorlevel 1 goto menu_accounts_services
)
call :require_admin accounts_admin_disable
if errorlevel 1 goto menu_accounts_services
net user Administrator /active:no
pause & goto menu_accounts_services

:accounts_spooler
if not defined PC_TOOLS_ELEVATED_CHILD (
    call :open_windows_tool "Restart tiskove sluzby" "Restartuje sluzbu Spooler pro reseni potizi s tiskem." "Tiskove ulohy mohou byt preruseny. Vyžaduje UAC."
    if errorlevel 1 goto menu_accounts_services
)
call :require_admin accounts_spooler
if errorlevel 1 goto menu_accounts_services
powershell -NoProfile -Command "try { Restart-Service -Name Spooler -Force -ErrorAction Stop; exit 0 } catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
if errorlevel 1 (
    echo [!] Spooler se nepodarilo restartovat.
) else (
    echo [*] Spooler byl restartovan.
)
pause & goto menu_accounts_services

:accounts_explorer
call :open_windows_tool "Restart Průzkumníka Windows" "Ukonci a znovu spusti proces Explorer." "Pracovni plocha a hlavni panel na chvili zmizi; bezne otevrene soubory zustanou zachovany."
if errorlevel 1 goto menu_accounts_services
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
if errorlevel 1 echo [!] Průzkumníka se nepodarilo znovu spustit.
goto menu_accounts_services

:require_admin
powershell.exe -NoProfile -Command "$id=[Security.Principal.WindowsIdentity]::GetCurrent(); $p=New-Object Security.Principal.WindowsPrincipal($id); if($p.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)){exit 0}; exit 1"
if not errorlevel 1 exit /b 0
if defined PC_TOOLS_ELEVATED_CHILD (
    echo [!] Tato akce vyzaduje spravce; zvyseni opravneni se nepodarilo.
    exit /b 1
)
if "%~1"=="" (
    echo [!] Chybi identifikator pozadovane akce.
    exit /b 1
)
set "PC_TOOLS_ADMIN_SCRIPT=%~f0"
set "PC_TOOLS_ADMIN_ACTION=%~1"
echo [!] Tato akce vyzaduje opravneni spravce. Potvrdte pozadavek Windows UAC.
powershell.exe -NoProfile -Command "try { Start-Process -FilePath $env:PC_TOOLS_ADMIN_SCRIPT -ArgumentList ('--admin-action '+$env:PC_TOOLS_ADMIN_ACTION) -Verb RunAs -Wait -ErrorAction Stop; exit 0 } catch { [Console]::Error.WriteLine('UAC request failed: '+$_.Exception.Message); exit 1 }"
set "PC_TOOLS_ADMIN_RESULT=%errorlevel%"
set "PC_TOOLS_ADMIN_SCRIPT="
set "PC_TOOLS_ADMIN_ACTION="
if not "%PC_TOOLS_ADMIN_RESULT%"=="0" (
    echo [!] UAC nebylo udeleno; akce nebyla provedena.
    set "PC_TOOLS_ADMIN_RESULT="
    exit /b 1
)
set "PC_TOOLS_ADMIN_RESULT="
exit /b 2

:open_windows_tool
cls
color 0b
echo.
echo   =======================================================================================================================
echo    TITAN QUANTUM MAINFRAME  //  PREHLED AKCE
echo   =======================================================================================================================
echo.
echo    NASTROJ : %~1
echo    FUNKCE  : %~2
echo    DOPAD   : %~3
echo.
echo   =======================================================================================================================
echo    [C] Pokracovat k provedeni / otevreni     [B] Zpet do aktualni nabidky
echo   =======================================================================================================================
choice /c CB /n /m ">> Potvrdte dalsi krok: "
if errorlevel 2 exit /b 1
if not "%~4"=="" (
    start "" "%~4"
    if errorlevel 1 echo [!] Nastroj se nepodarilo spustit. Zkontrolujte, zda je ve Windows dostupny.
)
exit /b 0

:: ========================================================
::  ANIMOVANE UKONCENI A ODPOJENI MAINFRAME (BEZ MELODIE)
:: ========================================================
:konec
cls
color 0b
echo.
echo   =======================================================================================================================
echo    TITAN QUANTUM MAINFRAME  //  PC TOOLS
echo    Ukoncovani aplikace...
echo   =======================================================================================================================
echo.
timeout /t 1 /nobreak >nul
color 07
exit /b
