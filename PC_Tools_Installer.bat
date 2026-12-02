@echo off
setlocal
chcp 65001 >nul
title TITAN QUANTUM MAINFRAME // PC TOOLS SETUP
color 0b
cls
echo.
echo   ================================================================
echo        TITAN QUANTUM MAINFRAME  //  PC TOOLS SETUP
echo   ================================================================
echo        Uzivatelska instalace  ^|  bez UAC
echo.
for %%F in (PC_Tools.bat PC_Tools_Installer.ps1 PC_Tools_Uninstaller.ps1 PC_Tools.ico) do (
    if not exist "%~dp0%%F" (
        color 0c
        echo   [CHYBA] Balicek je nekompletni; chybi soubor %%F.
        echo   Opravte slozku balicku a spustte instalator znovu.
        pause
        exit /b 1
    )
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0PC_Tools_Installer.ps1"
if errorlevel 1 (
    echo.
    echo   [CHYBA] Instalace se nedokoncila. Viz chybova zprava vyse.
    pause
    exit /b 1
)
exit /b 0