@echo off
chcp 65001 >nul
setlocal
title Separator dni - Thunderbird

echo.
echo  ============================================
echo   Separator dni w liscie wiadomosci
echo   Thunderbird - instalator
echo  ============================================
echo.

if exist "%~dp0config.js" if exist "%~dp0dayseparator\userChrome.js" goto rozpakowany
echo  BLAD: najpierw rozpakuj ZIP-a.
echo  Prawy przycisk na pliku ZIP - Wyodrebnij wszystkie,
echo  potem uruchom install.bat z rozpakowanego folderu.
goto koniec

:rozpakowany
net session >nul 2>&1
if %errorlevel% equ 0 goto admin
if "%~1"=="admin" goto brakpraw
echo  Za chwile Windows zapyta o zgode - kliknij TAK.
echo  Instalacja pokaze sie w nowym oknie.
rem Sciezka moze miec spacje i nawiasy, np. "folder (1)", dlatego idzie
rem przez cmd /s w cudzyslowie. "pause" pilnuje, zeby okno nie zniklo.
set "TEN_PLIK=%~f0"
powershell -NoProfile -Command "$q=[string][char]34; try { Start-Process -FilePath $env:ComSpec -ArgumentList ('/d /s /c '+$q+$q+$env:TEN_PLIK+$q+' admin & pause'+$q) -Verb RunAs -ErrorAction Stop } catch { exit 1 }"
if %errorlevel% equ 0 exit /b 0

:brakpraw
echo.
echo  BLAD: bez uprawnien administratora nie da sie zainstalowac.
goto koniec

:admin
tasklist /fi "imagename eq thunderbird.exe" 2>nul | find /i "thunderbird.exe" >nul
if %errorlevel% neq 0 goto szukaj
echo  UWAGA: Thunderbird jest uruchomiony.
echo  Zamknij go: Plik - Zakoncz, i uruchom instalator ponownie.
goto koniec

:szukaj
set "ILE=0"
set "PROBLEM=0"
set "TB=%ProgramFiles%\Mozilla Thunderbird"
if exist "%TB%\thunderbird.exe" call :instaluj
if "%PROBLEM%"=="1" goto koniec
set "TB=%ProgramFiles(x86)%\Mozilla Thunderbird"
if exist "%TB%\thunderbird.exe" call :instaluj
if "%PROBLEM%"=="1" goto koniec
if not "%ILE%"=="0" goto gotowe

echo  Nie znaleziono Thunderbirda w standardowej lokalizacji.
echo.
set "TB="
set /p TB="  Podaj sciezke do folderu Thunderbirda: "
if exist "%TB%\thunderbird.exe" goto reczna
echo.
echo  BLAD: w podanej sciezce nie ma thunderbird.exe
goto koniec

:reczna
call :instaluj
if "%PROBLEM%"=="1" goto koniec

:gotowe
echo.
echo  ============================================
echo   GOTOWE
echo  ============================================
echo.
echo  Uruchom Thunderbirda i ustaw widok:
echo.
echo    Alt - Widok - Sortowanie wedlug - Daty
echo    Alt - Widok - Sortowanie wedlug - odznacz "Pogrupowane"
echo.
echo  Kreski pojawia sie miedzy wiadomosciami z roznych dni.

:koniec
echo.
if not "%~1"=="admin" pause
exit /b 0

rem ---- instalacja do folderu z TB; blad = PROBLEM=1 ----
:instaluj
set "PROBLEM=1"
echo  Znaleziono: "%TB%"
if not exist "%TB%\updated\thunderbird.exe" goto kopiuj
echo.
echo  UWAGA: czeka pobrana aktualizacja Thunderbirda.
echo  Skasowalaby nowe pliki, wiec najpierw trzeba ja wgrac:
echo    1. Uruchom Thunderbirda i poczekaj, az sie zaktualizuje.
echo    2. Zamknij go i uruchom ten instalator jeszcze raz.
echo.
set "ODP="
set /p ODP="  Enter = zakoncz, T = instaluj mimo to: "
if /i not "%ODP%"=="T" exit /b 1

:kopiuj
echo  Kopiowanie plikow...
if not exist "%TB%\defaults\pref" mkdir "%TB%\defaults\pref"
if not exist "%TB%\dayseparator" mkdir "%TB%\dayseparator"
copy /y "%~dp0config.js" "%TB%\config.js" >nul
if errorlevel 1 goto blad
copy /y "%~dp0defaults\pref\config-prefs.js" "%TB%\defaults\pref\config-prefs.js" >nul
if errorlevel 1 goto blad
copy /y "%~dp0dayseparator\userChrome.js" "%TB%\dayseparator\userChrome.js" >nul
if errorlevel 1 goto blad
copy /y "%~dp0dayseparator\userChrome.css" "%TB%\dayseparator\userChrome.css" >nul
if errorlevel 1 goto blad
set "ILE=1"
set "PROBLEM=0"
exit /b 0

:blad
echo.
echo  BLAD podczas kopiowania plikow.
echo  Sprawdz, czy Thunderbird jest zamkniety.
exit /b 1
