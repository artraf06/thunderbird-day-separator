# Thunderbird Day Separator

*[English](#thunderbird-day-separator) | [Polski](#thunderbird-day-separator-pl)*

Draws a horizontal line between messages from different days in the Thunderbird message list — without having to enable "Grouped By Sort".

Tested on Thunderbird 153 (Windows 10).

## The problem

Thunderbird's built-in date grouping only splits messages into buckets: Today / Yesterday / Last 7 Days / Last 14 Days / Older. Inside those buckets there is no separation between individual days.

CSS alone cannot solve this — it cannot compare dates in adjacent rows. A script is needed to detect day boundaries and add a CSS class.

## How it works

`userChrome.js` takes the date of each message in the list, compares it with the previous message, and adds a `dzien-start` class when the day changes. A `MutationObserver` recalculates this while scrolling (the list is virtualized). CSS draws the line on that class.

## Quick install (Windows)

1. Download the repo (green **Code** button → **Download ZIP**) and extract it
2. Double-click `installer/install.bat` and confirm the Windows prompt with **Yes**
3. Restart Thunderbird, then: View → Sort by → Date, and uncheck "Grouped By Sort"

Installs system-wide (all Windows users). No profile edits, no config flags needed.

> Note: a Thunderbird update wipes the files. Just run the installer again.

## Manual install

If you can't run the installer (e.g. macOS/Linux, or you prefer to do it by hand):

**1. Enable custom stylesheets**
Settings → General → scroll down → Config Editor →
set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`

**2. Copy files to your profile**
Find the profile folder: Help → Troubleshooting Information → Profile Folder → Open Folder.
Create a `chrome` subfolder if it doesn't exist, and copy there:
- `profile-chrome/userChrome.css`
- `profile-chrome/userChrome.js`

**3. Copy files to the installation folder**
(Windows: `C:\Program Files\Mozilla Thunderbird\`, needs admin rights)
- `program-files/config.js` → into the main folder
- `program-files/defaults/pref/config-prefs.js` → into `defaults/pref/`

**4. Set the view**
View → Sort by → Date, and make sure "Grouped By Sort" is **unchecked**

**5. Restart Thunderbird**

> Make sure file extensions are correct — Notepad may silently add `.txt`.
> Files must be exactly `userChrome.css`, `userChrome.js`, `config.js`, `config-prefs.js`.

## Customizing the line

Easiest: close Thunderbird, double-click `installer/ustaw-kreski.bat`, then pick a color and thickness.

Edit `userChrome.css` (in `dayseparator/` for the installer version, or in your profile's `chrome/` for the manual version) and restart Thunderbird:

```css
/* thickness, style and colour */
border-top: 4px solid #333 !important;

/* thinner, dashed */
border-top: 2px dashed #999 !important;

/* highlight the whole first message of each day */
border-top: 3px solid #4a90d9 !important;
background-color: #eef5fc !important;
```

## Notes

- Updating Thunderbird wipes the files in the installation directory — run the installer again (or re-copy the two `program-files` files)
- Works with any language and date format
- Thunderbird 155 and 153.2 ESR started blocking scripts loaded from disk. If the lines disappeared after an update, download the current version and run the installer again
- This is not an official add-on. Mozilla does not support `userChrome.js`

## Troubleshooting

If the lines do not appear, open the Error Console (Ctrl+Shift+J):

- **"userChrome.js NOT FOUND"** → the loader works but the file is in the wrong place or misnamed. The message shows the exact path Thunderbird is looking in.
- **Console completely silent, no mention of config.js** → the loader didn't start. Check that `config.js` is in the main installation folder (NOT in a `chrome` subfolder) and `config-prefs.js` is in `defaults/pref`.
- **"Trying to load untrusted URI"** → you have the old `config.js`. Download the current version and install it again.


## Support

If this saved you some time: [buy me a coffee](https://buymeacoffee.com/artraf) ☕

## License

MIT

---

# Thunderbird Day Separator (PL)

Rysuje poziomą linię między wiadomościami z różnych dni w liście wiadomości Thunderbirda — bez konieczności włączania trybu "Pogrupowane".

Testowane na Thunderbird 153 (Windows 10).

## Problem

Wbudowane grupowanie po dacie dzieli maile tylko na koszyki: Dzisiaj / Wczoraj / Ostatnie 7 dni / Ostatnie 14 dni / Starsze. Wewnątrz koszyków nie ma podziału na poszczególne dni.

CSS sam tego nie rozwiąże — nie potrafi porównać daty w sąsiednich wierszach. Dlatego potrzebny jest skrypt, który wyznacza granice dni i dokleja klasę CSS.

## Jak to działa

`userChrome.js` bierze datę każdej wiadomości na liście, porównuje ją z poprzednią wiadomością i przy zmianie dnia dokleja klasę `dzien-start`. `MutationObserver` przelicza to przy przewijaniu (lista jest wirtualizowana). CSS rysuje linię na tej klasie.

## Szybka instalacja (Windows)

1. Pobierz repo (zielony przycisk **Code** → **Download ZIP**) i rozpakuj
2. Kliknij dwa razy `installer/install.bat` i potwierdź pytanie Windows przyciskiem **Tak**
3. Zrestartuj Thunderbirda, potem: Widok → Sortowanie według → Daty, i odznacz "Pogrupowane"

Instaluje globalnie (dla wszystkich użytkowników Windows). Bez grzebania w profilu.

> Uwaga: aktualizacja Thunderbirda kasuje pliki. Wystarczy uruchomić instalator ponownie.

## Instalacja ręczna

Jeśli nie możesz użyć instalatora (np. macOS/Linux albo wolisz zrobić to ręcznie):

**1. Włącz obsługę własnych stylów**
Ustawienia → Ogólne → przewiń na dół → Edytor ustawień →
ustaw `toolkit.legacyUserProfileCustomizations.stylesheets` na `true`

**2. Skopiuj pliki do profilu**
Znajdź folder profilu: Pomoc → Informacje do rozwiązywania problemów → Folder profilu → Otwórz folder.
Utwórz podfolder `chrome`, jeśli go nie ma, i skopiuj tam:
- `profile-chrome/userChrome.css`
- `profile-chrome/userChrome.js`

**3. Skopiuj pliki do folderu instalacyjnego**
(Windows: `C:\Program Files\Mozilla Thunderbird\`, wymaga uprawnień administratora)
- `program-files/config.js` → do głównego folderu
- `program-files/defaults/pref/config-prefs.js` → do `defaults/pref/`

**4. Ustaw widok**
Widok → Sortowanie według → Daty, i upewnij się, że "Pogrupowane" jest **odznaczone**

**5. Zrestartuj Thunderbirda**

> Pilnuj rozszerzeń plików — Notatnik może po cichu dorobić `.txt`.
> Pliki muszą nazywać się dokładnie: `userChrome.css`, `userChrome.js`, `config.js`, `config-prefs.js`.

## Zmiana wyglądu kreski

Najprościej: zamknij Thunderbirda, kliknij dwa razy `installer/ustaw-kreski.bat` i wybierz kolor oraz grubość.

Otwórz `userChrome.css` (w folderze `dayseparator/` przy wersji z instalatorem, albo w `chrome/` w profilu przy wersji ręcznej) i zrestartuj Thunderbirda:

```css
/* grubość, styl i kolor */
border-top: 4px solid #333 !important;

/* cieńsza, przerywana */
border-top: 2px dashed #999 !important;

/* podświetlenie całej pierwszej wiadomości z danego dnia */
border-top: 3px solid #4a90d9 !important;
background-color: #eef5fc !important;
```

## Uwagi

- Aktualizacja Thunderbirda kasuje pliki z katalogu instalacyjnego — uruchom instalator ponownie (albo skopiuj ręcznie dwa pliki z `program-files`)
- Działa z każdym językiem i formatem daty
- Thunderbird 155 i 153.2 ESR zaczęły blokować skrypty wczytywane z dysku. Jeśli kreski zniknęły po aktualizacji, pobierz aktualną wersję i uruchom instalator ponownie
- To nie jest oficjalny dodatek. Mozilla nie wspiera `userChrome.js`

## Diagnostyka

Jeśli linie się nie pojawiają, otwórz Konsolę błędów (Ctrl+Shift+J):

- **"userChrome.js NIE ZNALEZIONY"** → loader działa, ale plik jest w złym miejscu lub ma złą nazwę. Komunikat pokaże dokładną ścieżkę, w której Thunderbird szuka.
- **Konsola całkiem cicha, żadnej wzmianki o config.js** → loader nie wystartował. Sprawdź, czy `config.js` jest w głównym folderze instalacyjnym (NIE w podfolderze `chrome`) i czy `config-prefs.js` jest w `defaults/pref`.
- **"Trying to load untrusted URI"** → masz stary `config.js`. Pobierz aktualną wersję i zainstaluj ponownie.

## Wsparcie

Jeśli to Ci pomogło: [postaw mi kawę](https://buymeacoffee.com/artraf) ☕

## Licencja

MIT
