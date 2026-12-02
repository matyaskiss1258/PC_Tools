🛡️ TITAN QUANTUM MAINFRAME // PC TOOLS
========================================

🟢 STÁHNOUT PC TOOLS
--------------------
[⬇️ Stáhnout instalační balíček posledního veřejného vydání (ZIP)](https://github.com/matyaskiss1258/PC_Tools/releases/latest/download/PC_Tools-latest.zip)

[📦 Stránka vydání (verze, poznámky a kontrolní součty)](https://github.com/matyaskiss1258/PC_Tools/releases/latest)

[🗂️ ZIP zdrojových souborů z větve main](https://github.com/matyaskiss1258/PC_Tools/archive/refs/heads/main.zip)

Instalační balíček z Releases obsahuje verzované zdrojové soubory a není to
samostatný instalační program (.exe). Rozbalte celý ZIP do jedné složky a
spusťte PC_Tools_Installer.bat. Zdrojový ZIP z větve main je záložní možnost
pro ruční instalaci; může obsahovat nepublikované změny a není totožný
s ověřeným balíčkem vydání.

📌 O PROJEKTU
-------------
PC Tools je sada systémových, diagnostických a údržbových nástrojů pro Windows.
Rozhraní používá příkazový řádek (CMD) a PowerShell, textové nabídky, barevné
obrazovky a vizuální styl TITAN QUANTUM MAINFRAME. Aplikace spojuje některé
vestavěné nástroje Windows a přehledné příkazy do kategorií; nejde o vlastní
ovladač ani náhradu Windows Settings.

Většina operací se spustí až po výběru uživatele. U akcí, které mohou měnit
systém, aplikace zobrazí popis a podle akce vyžádá potvrzení nebo oprávnění
správce přes UAC. Samotné spuštění aplikace ani její instalace UAC nevyžadují.
Některé volby otevírají systémový nástroj, ve kterém může uživatel následně
provést další změny.

🧭 NAVIGACE A ROZHRANÍ
---------------------
- Hlavní nabídka rozděluje funkce do tematických modulů a podsložek.
- V nabídkách se naviguje písmenem nebo číslem uvedeným u položky.
- Z znamená návrat do hlavní nabídky; X ukončí aplikaci.
- Konzolové systémové nástroje a skryté diagnostiky nejprve zobrazí kartu
  s účelem, očekávaným dopadem a tlačítkem pro návrat do nabídky.
- Na kartě znamená C pokračovat a B vrátit se do aktuální nabídky.
- U běžných akcí následuje podrobný popis a případné potvrzení. U rizikových
  zásahů je navíc časový zámek a potvrzovací sekvence ASDF.
- Windows může zobrazit vlastní potvrzení nebo UAC i po výběru akce v aplikaci.

🧰 CO APLIKACE OBSAHUJE
----------------------

1. Síť a diagnostika
   - Ping na veřejnou adresu 8.8.8.8, jednorázově nebo průběžně.
   - Výpis konfigurace síťových adaptérů a test DNS.
   - Vyčištění DNS cache.
   - Obnovení DHCP adresy; tato chráněná akce může krátce přerušit připojení
     a při potřebě správce vyžádá UAC.
   - Zobrazení uložených Wi-Fi profilů a jejich klíčů. Hesla se zobrazí
     v terminálu až po výslovném potvrzení ZOBRAZIT; chraňte obrazovku před
     ostatními a výstup nikomu nesdílejte.
   - Přehled naslouchajících a aktivních síťových spojení, traceroute
     a nslookup.
   - Reset Winsock a TCP/IP vyžaduje správce a může změnit síťovou konfiguraci
     nebo vyžadovat restart Windows.

2. Čištění a opravy Windows
   - Úklid dočasných souborů uživatele a Windows; používá se s oprávněním
     správce jen pro chráněné části.
   - Vestavěný Průvodce vyčištěním disku.
   - Vyprázdnění stažené cache Windows Update. Aplikace dočasně zastaví
     služby Windows Update a BITS a znovu spustí ty, které před akcí běžely.
   - Vysypání Koše na všech discích. Jde o nevratné odstranění jeho obsahu.
   - Odstranění cache miniatur. Pokud běží Explorer, aplikace ho restartuje.
   - Vyčištění cache Edge a Chrome v profilu Default. Ukončí běžící procesy
     těchto prohlížečů a nemaže uložená hesla, záložky ani historii.
   - SFC /scannow kontroluje a může opravovat chráněné systémové soubory.
   - DISM /RestoreHealth kontroluje a opravuje obraz Windows; může potřebovat
     přístup k Windows Update nebo internetu. Obě opravy vyžadují správce.
   - Rizikové volby: nevratné odstranění starších komponent WinSxS přes
     /ResetBase, smazání všech stínových kopií VSS, odstranění crash dumpů,
     vymazání protokolů událostí a restart Exploreru při obnově cache ikon.
     Před jejich spuštěním se zobrazí varování a bezpečnostní potvrzení.

3. Systém, hardware a diagnostika
   - Přehled vytížení CPU/RAM, disků, procesoru, modulů RAM, základní desky,
     BIOSu, grafické karty a SMART hlášení disků přes systémové rozhraní WMI.
   - Report baterie se ukládá do HTML souboru v uživatelském profilu.
   - Otevírání Správce zařízení, Správy disků, Prohlížeče událostí, Služeb,
     Místních zásad skupiny, Editoru registru, Sledování prostředků,
     Sledování výkonu, Konfigurace systému a diagnostiky DirectX.
   - Otevření těchto konzolí samo o sobě neprovede jejich změny. Úpravy
     ovladačů, oddílů, služeb, registru, zásad nebo startu Windows mohou
     vyžadovat UAC a mohou mít dopady popsané v kartě nástroje.
   - Další nástroje Windows: Záznamník kroků, Diagnostika paměti, ověření
     podpisů ovladačů, Informace o systému, nástroj Microsoft MRT, kalibrace
     barev a Síťová připojení. Test RAM může vyžadovat restart. Záznamník kroků
     i systémové reporty mohou obsahovat citlivé údaje; před sdílením je
     zkontrolujte.

4. Bezpečnost a pokročilé zásahy
   - Přehled stavu Microsoft Defenderu a firewallu, rychlý Defender sken,
     aktualizace virových definic, seznam uživatelů a správců, audit portů
     s PID, položky automatického spuštění, TPM a Secure Boot.
   - Rychlý sken a aktualizace definic vyžadují správce; stažení definic
     potřebuje připojení k internetu.
   - Obnovení výchozích pravidel firewallu vyžaduje správce a může odstranit
     vlastní pravidla.
   - PANIC KILLSWITCH deaktivuje síťové adaptéry. Přeruší síťové připojení;
     pro ruční opětovné zapnutí lze použít Windows Síťová připojení.
     Jde o chráněnou akci s dodatečným bezpečnostním potvrzením.
   - Rizikové opravy: naplánování kontroly disku CHKDSK, reset komponent
     Windows Update, obnova souboru HOSTS (původní soubor se zálohuje),
     vypnutí Fast Startup, vypnutí hibernace, ukončení nereagujících aplikací
     a změna SafeBoot. Účinky, vratnost a případný restart jsou zobrazeny
     před potvrzením. Ukončené aplikace mohou přijít o neuložená data.

5. Napájení a procesy
   - Zamknutí stanice, odhlášení, okamžitý restart a vypnutí; restart a vypnutí
     vyžadují samostatné potvrzení.
   - Restart do UEFI/BIOS vyžaduje správce a podporu daného zařízení.
   - TOP 10 procesů podle spotřeby paměti.
   - Přidání schématu napájení Ultimate Performance; Windows může toto schéma
     na některých zařízeních nepodporovat.
   - Časované vypnutí přijímá celé minuty v rozsahu 1 až 5 250 000. Zrušení
     plánovaného vypnutí je dostupné samostatnou volbou.

6. Účty a služby
   - Vytvoření lokálního účtu a přidání do skupiny Administrators; tato akce
     vyžaduje správce a heslo zadává systémový dialog. Jméno je omezené na
     1–20 znaků: písmena a čísla na začátku, dále také mezera, tečka, _ nebo -.
   - Povolení nebo zakázání vestavěného účtu Administrator; vyžaduje UAC.
   - Restart procesu Exploreru a restart tiskové služby Spooler.

7. Software a aktualizace
   - Otevření Windows Update a nastavení nainstalovaných aplikací.
   - Winget zobrazuje přehled dostupných aktualizací; aplikace voláním
     `winget upgrade` nic sama neinstaluje. Není-li winget dostupný, nabídne
     Microsoft Store.
   - Export seznamu nainstalovaných aplikací na plochu a zobrazení stavu
     aktivace Windows.

🌐 ONLINE AKTUALIZACE A VYDÁNÍ
-----------------------------
Veřejná online aktualizace je dostupná z nabídky instalátoru. Stahuje pouze
nejnovější zveřejněný GitHub Release, ne libovolný soubor z internetu.
Instalátor vyžaduje verzovaný balíček `PC_Tools-<verze>.zip` a přiložený
`.sha256` soubor, ověří hash, přítomnost všech instalačních souborů a soulad
verze s tagem vydání. Při chybě nebo nesouladu balíček nenasadí. Aktualizaci
je nutné před instalací výslovně potvrdit.

Vydání se vytváří pro tag odpovídající verzi instalátoru (např. v1.5.0).
Workflow po zveřejnění vydání zabalí instalační soubory a README, vytvoří
SHA-256 kontrolní soubory a připojí verzovaný balíček i stabilní alias
`PC_Tools-latest.zip` k vydání. Pokud zatím žádné zveřejněné vydání není,
online volba zobrazí vysvětlení a nabídne ruční instalaci přes místní balíček.
Pro ruční postup použijte ZIP z odkazu výše a volbu instalátoru pro výběr
složky. Repozitář musí zůstat veřejně dostupný, aby anonymní stahování fungovalo.

🔧 INSTALACE, OPRAVA A OBNOVA
-----------------------------
1. Stáhněte a rozbalte kompletní instalační ZIP do jedné složky.
2. Spusťte `PC_Tools_Installer.bat`. Pro běžnou instalaci není potřeba UAC.
3. Zvolte instalaci, aktualizaci nebo opravu z místní složky. Při spuštění
   instalátoru z nabídky Start vyberte složku nového balíčku.
4. Instalátor ověří potřebné soubory, připraví kopii a před přepsáním uloží
   zálohu dosavadních instalačních souborů.
5. Zástupci se vytvoří v nabídce Start; zástupce na ploše je volitelný.
6. Při chybě nasazení se instalátor pokusí obnovit původní soubory.
7. Volba obnovy nabídne dostupné zálohy. Před obnovou současné verze se tato
   verze uloží do nové zálohy.

Instalace je pro aktuální účet v jeho uživatelském profilu. Zapisuje aplikaci
a zástupce, registruje odinstalaci v HKCU a používá uživatelské složky pro
logy a zálohy. Neinstaluje ovladače ani systémové služby. Před aktualizací
zavřete běžící PC Tools.

🗑️ ODINSTALACE
---------------
Odebrání je dostupné z nabídky Start > PC Tools > Uninstall PC Tools nebo
Windows Nastavení > Aplikace. Výchozí volba odebere aplikaci a její zástupce,
ale ponechá zálohy a protokoly. Samostatná volba odstraní také zálohy
a protokoly po výslovném potvrzení. Osobní reporty a soubory vytvořené na
ploše se nemažou.

🔒 BEZPEČNOST A DOPADY
----------------------
- Aplikace běžně neběží jako správce. UAC se žádá pro konkrétní chráněnou akci,
  nikoli při samotném startu nebo instalaci.
- UAC potvrzuje Windows; odmítnutí znamená, že chráněná akce nebude provedena.
- Rizikové operace používají dodatečnou obrazovku varování, časový zámek
  a potvrzovací sekvenci. Toto potvrzení nenahrazuje zálohu ani nenavrací
  nevratně odstraněná data.
- Před destruktivní údržbou zvažte zálohu. VSS, Koš, logy a crash dumpy mohou
  obsahovat jedinou dostupnou kopii důležitých informací.
- Při práci s Wi-Fi hesly, systémovými reporty a záznamy obrazovky chraňte
  soukromí.
- Aktualizace se stahují přes HTTPS z veřejného GitHub API a release assetů.
  SHA-256 kontrola ověřuje shodu se souborem přiloženým k témuž vydání.
  Nepředstavuje nezávislý podpis vydavatele.
- Nezadávejte do konzole příkazy ani potvrzovací vstupy, kterým nerozumíte.

🧩 SOUBORY V REPOZITÁŘI
-----------------------
- `PC_Tools.bat` – hlavní konzolová aplikace a její nabídky/nástroje.
- `PC_Tools_Installer.bat` – vstupní soubor instalátoru.
- `PC_Tools_Installer.ps1` – instalace, opravy, místní zálohy a ověřené
  stahování veřejných verzí.
- `PC_Tools_Uninstaller.ps1` – odinstalace a volitelné odstranění dat aplikace.
- `PC_Tools.ico` – ikona používaná zástupci.
- `.github/workflows/package-release.yml` – sestavení ZIPu a SHA-256 assetů
  po zveřejnění verzovaného GitHub Release.
- `.gitignore` – ignorování místních zástupců a provozních dat.
- `README.md` – tento návod.

🩺 ŘEŠENÍ POTÍŽÍ
----------------
- Instalátor hlásí neúplný balíček: ověřte, že jste rozbalili celý ZIP
  a vybrali správnou složku, ne složku nainstalované aplikace.
- Online aktualizace není dostupná: ověřte připojení k internetu a stránku
  Releases. Pokud vydání ještě nebylo publikováno nebo neobsahuje ZIP a SHA-256,
  použijte kompletní lokální balíček.
- Kontrola SHA-256 selhala: balíček neinstalujte; zkuste jej stáhnout znovu
  z oficiální stránky vydání.
- Chráněná akce se nespustila: ověřte, zda jste schválili výzvu UAC.
- Nástroj nebo příkaz není ve Windows dostupný: některé funkce závisí na
  edici Windows, konkrétním hardwaru, síťovém připojení nebo nainstalovaném
  winget.
- Protokoly instalátoru jsou v `%LOCALAPPDATA%\PC Tools\Logs`; zálohy jsou
  v `%LOCALAPPDATA%\PC Tools\Backups`.

✅ OVĚŘENÍ BALÍČKU
------------------
Před online instalací instalátor porovnává SHA-256 staženého ZIPu s kontrolním
souborem přiloženým k vydání. Veřejný repozitář a jeho assety lze zkontrolovat
na stránce GitHub Releases. Pro ručně stažený zdrojový ZIP z větve main tato
kontrola release souboru neplatí.

🛡️ TITAN QUANTUM MAINFRAME // PC TOOLS
Veřejný zdrojový kód: [matyaskiss1258/PC_Tools](https://github.com/matyaskiss1258/PC_Tools)
