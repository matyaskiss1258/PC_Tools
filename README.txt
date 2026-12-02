TITAN QUANTUM MAINFRAME - PC TOOLS
===================================

SOUBORY
- PC_Tools.bat              Hlavni aplikace s prehlednymi kategoriemi a podslozkami.
- PC_Tools.ico              Vlastni ikona aplikace (vice velikosti).
- PC_Tools_Installer.bat    Spusteni instalatoru.
- PC_Tools_Installer.ps1    Uzivatelska instalace, oprava a kontrola stavu.
- PC_Tools_Uninstaller.ps1  Uzivatelska odinstalace.
- .gitignore                Vylouci mistni data a odkazy s cestami tohoto pocitace.
- README.txt                Tento navod.

OVLADANI A KATEGORIE
Hlavni nabidka deli nastroje do kategorii: sit, cisteni a opravy, system a hardware,
bezpecnost, napajeni, uzivatelske ucty a sluzby, software a aktualizace.
Sitove, systemove a bezpecnostni nastroje maji dalsi podslozky.

INSTALACE
1. Ponechte vsechny soubory v teto slozce.
2. Spustte PC_Tools_Installer.bat nebo zastupce PC Tools Setup.
3. Instalace je jen pro aktualni ucet a nevyzaduje UAC.
4. Pred zmenou instalator vytvori casovou zalohu puvodnich souboru.
5. Instalator vytvari zastupce v Nabidce Start; zastupce na plose je volitelny.

AKTUALIZACE A OPRAVA
1. Ziskejte a rozbalte novy kompletni balicek do jedne slozky. Instalator nic nestahuje z internetu.
2. Zavrete PC Tools a spustte PC_Tools_Installer.bat. Pri spusteni z Nabidky Start vyberte slozku noveho balicku.
3. Instalator overi soubory a verzi, pripravi docasnou kopii, zazalohuje stavajici instalaci a nasadi novou.
4. Zalohy najdete v %LOCALAPPDATA%\PC Tools\Backups; volba [2] instalatoru obnovi predchozi verzi.
5. Pri chybe pri kopirovani se instalator pokusi vratit puvodni soubory. Protokol je v %LOCALAPPDATA%\PC Tools\Logs\Installer.log.

SPUSTENI
PC Tools se spusti bez UAC. Windows pozada o opravneni spravce az pri vyberu chranene
systemove akce, napriklad opravy Windows, resetu site, sprave uctu nebo zmene systemu.
Bezne diagnosticke a uzivatelske funkce zustavaji dostupne bez zvyseni opravneni.
Instalator ani odinstalator opravneni spravce nevyzaduji.

ODEBRANI
Po instalaci pouzijte nabidku Start > PC Tools > Uninstall PC Tools,
nebo Windows Nastaveni > Aplikace. Odinstalator ve vychozim stavu zachova
zalohy a protokoly. Osobni reporty a soubory na plose se nesmazou.
