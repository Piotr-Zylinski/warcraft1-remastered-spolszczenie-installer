> **Language Note / Uwaga językowa:** This document contains the exact same documentation in two languages: **English** (below) and **Polish** (further down). / Ten dokument zawiera dokładnie tę samą dokumentację w dwóch językach: **angielskim** (poniżej) oraz **polskim** (niżej).

---

# [ENGLISH VERSION] Warcraft I: Remastered - Polish Translation Installer (Inno Setup)

Source script for the automated installer of the Polish localization (`Spolszczenie PL`) for **Warcraft I: Remastered**.

## What the installer does
1. Automatically detects the **Warcraft I: Remastered** installation folder via Windows Registry or drive scanning (`Warcraft.exe`). Since game version **1.0.0.2762** `Warcraft.exe` and the `data` folder are in the `x86` subfolder; the installer finds it there, and if the main game folder is selected manually it switches to `x86` automatically.
2. Creates `.bak` backup copies of the 3 original English files (`BLQ55.ttf`, `NotoSans-Regular.ttf`, `enUS.json`).
3. Copies the modified Polish font and localization files into the `data` directory.
4. Creates an uninstaller shortcut (`Usunięcie spolszczenia` / *Remove Polish Translation*) in the main game folder that restores the original `.bak` files upon removal.
5. If the game is installed with Battle.net, the installer offers an option (checked by default) to create or fix the game's desktop shortcut so that the game is started through Battle.net (`Battle.net.exe --exec="launch W1R"`). The shortcut Battle.net creates by itself starts the game file directly, which ends with an error or a lost connection to Battle.net. After a game update Battle.net may create the faulty shortcut again - just run the installer once more (or start the game from Battle.net). Uninstalling the translation does not remove the shortcut.

## How to build the executable
1. Download and install [Inno Setup 7.1.1](https://jrsoftware.org) (or newer).
2. Next to `InstalatorSpolszczenieWarcraftIRemaster.iss` create a folder named `pliki` and extract the **manual package** of the mod into it, so that it contains `pliki\data\fonts\...` and `pliki\data\strings\...` (the `.txt` readme files are not needed).
3. Open `InstalatorSpolszczenieWarcraftIRemaster.iss` in **Inno Setup Compiler**.
4. Press `F9` (**Build -> Compile**) to generate `Warcraft_I_Remastered_Spolszczenie_v1.2.exe` in the `wynik` folder.

## Changelog
- **v1.2** - fixed the truncated "units destroyed" heading on the mission summary screen.
- **v1.1** - updated for game version 1.0.0.2762: game detection in the new `x86` subfolder, 2 new texts translated, option to create or fix the Battle.net desktop shortcut.
- **v1.0** - initial release.

---

# [POLISH VERSION / WERSJA POLSKA] Warcraft I: Remastered - Instalator Spolszczenia (Inno Setup)

*(To jest dokładne tłumaczenie powyższej dokumentacji angielskiej na język polski / Exact Polish translation of the English documentation above.)*

Skrypt źródłowy automatycznego instalatora polskiej wersji językowej (`Spolszczenie PL`) do gry **Warcraft I: Remastered**.

## Co robi instalator
1. Automatycznie wykrywa folder instalacyjny **Warcraft I: Remastered** w rejestrze systemu Windows lub poprzez skanowanie dysków w poszukiwaniu pliku `Warcraft.exe`. Od wersji gry **1.0.0.2762** plik `Warcraft.exe` i folder `data` znajdują się w podfolderze `x86`; instalator znajduje je tam, a po ręcznym wskazaniu głównego folderu gry sam przechodzi do `x86`.
2. Tworzy kopie zapasowe `.bak` 3 oryginalnych plików angielskich (`BLQ55.ttf`, `NotoSans-Regular.ttf`, `enUS.json`).
3. Kopiuje zmodyfikowane polskie czcionki oraz plik lokalizacyjny do folderu `data`.
4. Tworzy w głównym katalogu gry skrót deinstalatora (`Usunięcie spolszczenia`), który po uruchomieniu przywraca oryginalne pliki z kopii `.bak`.
5. Jeśli gra jest zainstalowana przez Battle.net, instalator proponuje opcję (domyślnie zaznaczoną) utworzenia lub naprawy skrótu gry na pulpicie, który uruchamia grę przez Battle.net (`Battle.net.exe --exec="launch W1R"`). Skrót tworzony przez Battle.net uruchamia plik gry bezpośrednio, co kończy się błędem albo utratą połączenia z Battle.net. Po aktualizacji gry Battle.net może ponownie utworzyć błędny skrót - wystarczy wtedy jeszcze raz uruchomić instalator (albo uruchamiać grę przez Battle.net). Odinstalowanie spolszczenia nie usuwa skrótu.

## Jak skompilować plik wykonywalny (.exe)
1. Pobierz i zainstaluj program [Inno Setup 7.1.1](https://jrsoftware.org) (lub nowszy).
2. Obok pliku `InstalatorSpolszczenieWarcraftIRemaster.iss` utwórz folder `pliki` i wypakuj do niego **paczkę manualną** spolszczenia, tak aby zawierał `pliki\data\fonts\...` oraz `pliki\data\strings\...` (pliki `.txt` z opisem nie są potrzebne).
3. Otwórz plik `InstalatorSpolszczenieWarcraftIRemaster.iss` w programie **Inno Setup Compiler**.
4. Naciśnij klawisz `F9` (**Build -> Compile**), aby wygenerować plik `Warcraft_I_Remastered_Spolszczenie_v1.2.exe` w folderze `wynik`.

## Historia zmian
- **v1.2** - poprawiony ucięty nagłówek „Zniszczone jednostki” na ekranie podsumowania misji.
- **v1.1** - dostosowanie do wersji gry 1.0.0.2762: wykrywanie gry w nowym podfolderze `x86`, przetłumaczone 2 nowe teksty, opcja utworzenia lub naprawy skrótu Battle.net na pulpicie.
- **v1.0** - pierwsze wydanie.
