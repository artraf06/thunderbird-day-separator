# Thunderbird Day Separator

*[English](#thunderbird-day-separator) | [Polski](#thunderbird-day-separator-pl)*

Draws a horizontal line between messages from different days in the Thunderbird message list — without having to enable "Grouped By Sort".

Tested on Thunderbird 153 (Windows 10).

## The problem

Thunderbird's built-in date grouping only splits messages into buckets: Today / Yesterday / Last 7 Days / Last 14 Days / Older. Inside those buckets there is no separation between individual days.

CSS alone cannot solve this — it cannot compare dates in adjacent rows. A script is needed to detect day boundaries and add a CSS class.

## How it works

`userChrome.js` reads the `aria-label` attribute of each row in the message list, extracts the date, compares it with the previous row, and adds a `dzien-start` class when the day changes. A `MutationObserver` recalculates this while scrolling (the list is virtualized). CSS draws the line on that class.

## Installation

1. Copy the contents of `program-files/` into the Thunderbird installation directory
   (Windows: `C:\Program Files\Mozilla Thunderbird\`) — requires administrator rights
2. Copy the contents of `profile-chrome/` into the `chrome` folder in your profile
   (find it via Help → Troubleshooting Information → Profile Folder).
   Create the `chrome` folder if it does not exist.
3. In the Config Editor (Settings → General → "Config Editor" at the bottom) set:
   `toolkit.legacyUserProfileCustomizations.stylesheets` = `true`
4. Disable grouping: View → Sort by → uncheck "Grouped By Sort" (keep "Date")
5. Restart Thunderbird

## Notes

- Updating Thunderbird wipes the files in the installation directory — they need to be copied again
- The script expects the `DD.MM.YYYY` date format in `aria-label`. For other locales, adjust the regular expression in `userChrome.js`
- This is not an official add-on. Mozilla does not support `userChrome.js`

## Troubleshooting

If the lines do not appear, open the Error Console (Ctrl+Shift+J) and temporarily add `Cu.reportError()` calls in the script to check whether it loads.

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

`userChrome.js` czyta atrybut `aria-label` każdego wiersza listy, wyciąga z niego datę, porównuje z poprzednim wierszem i przy zmianie dnia dokleja klasę `dzien-start`. `MutationObserver` przelicza to przy przewijaniu (lista jest wirtualizowana). CSS rysuje linię na tej klasie.

## Instalacja

1. Skopiuj zawartość `program-files/` do katalogu instalacyjnego Thunderbirda
   (Windows: `C:\Program Files\Mozilla Thunderbird\`) — wymaga uprawnień administratora
2. Skopiuj zawartość `profile-chrome/` do folderu `chrome` w profilu
   (znajdziesz go: Pomoc → Informacje do rozwiązywania problemów → Folder profilu).
   Jeśli folder `chrome` nie istnieje, utwórz go.
3. W Edytorze ustawień (Ustawienia → Ogólne → na dole "Edytor ustawień") ustaw:
   `toolkit.legacyUserProfileCustomizations.stylesheets` = `true`
4. Wyłącz grupowanie: Widok → Sortowanie według → odznacz "Pogrupowane" (zostaw "Daty")
5. Uruchom Thunderbirda ponownie

## Uwagi

- Aktualizacja Thunderbirda kasuje pliki z katalogu instalacyjnego — trzeba je wgrać ponownie
- Skrypt zakłada format daty `DD.MM.RRRR` w `aria-label`. W innej lokalizacji trzeba dostosować wyrażenie regularne w `userChrome.js`
- To nie jest oficjalny dodatek. Mozilla nie wspiera `userChrome.js`

## Diagnostyka

Jeśli linie się nie pojawiają, otwórz Konsolę błędów (Ctrl+Shift+J) i dodaj tymczasowo `Cu.reportError()` w skrypcie, żeby sprawdzić, czy się ładuje.

## Wsparcie

Jeśli to Ci pomogło: [postaw mi kawę](https://buymeacoffee.com/artraf) ☕


## Licencja

MIT