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

net session >nul 2>&1
if %errorlevel% equ 0 goto admin
echo  Za chwile Windows zapyta o zgode - kliknij TAK.
set "TEN_PLIK=%~f0"
powershell -NoProfile -Command "try { Start-Process -FilePath $env:TEN_PLIK -Verb RunAs -ErrorAction Stop } catch { exit 1 }"
if %errorlevel% equ 0 exit /b 0
echo.
echo  BLAD: bez uprawnien administratora nie da sie zainstalowac.
echo.
pause
exit /b 1

:admin
set "TB="
if exist "%ProgramFiles%\Mozilla Thunderbird\thunderbird.exe" set "TB=%ProgramFiles%\Mozilla Thunderbird"
if exist "%ProgramFiles(x86)%\Mozilla Thunderbird\thunderbird.exe" set "TB=%ProgramFiles(x86)%\Mozilla Thunderbird"

if "%TB%"=="" (
  echo  Nie znaleziono Thunderbirda w standardowej lokalizacji.
  echo.
  set /p TB="  Podaj sciezke do folderu Thunderbirda: "
)

if not exist "%TB%\thunderbird.exe" (
  echo.
  echo  BLAD: w podanej sciezce nie ma thunderbird.exe
  echo  Sciezka: %TB%
  echo.
  pause
  exit /b 1
)

echo  Znaleziono: %TB%
echo.

tasklist /fi "imagename eq thunderbird.exe" 2>nul | find /i "thunderbird.exe" >nul
if %errorlevel% equ 0 (
  echo  UWAGA: Thunderbird jest uruchomiony.
  echo  Zamknij go i uruchom instalator ponownie.
  echo.
  pause
  exit /b 1
)

if not exist "%TB%\updated\thunderbird.exe" goto kopiuj
echo  UWAGA: czeka pobrana aktualizacja Thunderbirda.
echo  Skasowalaby nowe pliki, wiec najpierw trzeba ja wgrac:
echo    1. Uruchom Thunderbirda i poczekaj, az sie zaktualizuje.
echo    2. Zamknij go i uruchom ten instalator jeszcze raz.
echo.
set "ODP="
set /p ODP="  Enter = zakoncz, T = instaluj mimo to: "
if /i not "%ODP%"=="T" exit /b 1
echo.

:kopiuj
echo  Kopiowanie plikow...

copy /y "%~dp0config.js" "%TB%\config.js" >nul
if errorlevel 1 goto blad

if not exist "%TB%\defaults\pref" mkdir "%TB%\defaults\pref"
copy /y "%~dp0defaults\pref\config-prefs.js" "%TB%\defaults\pref\config-prefs.js" >nul
if errorlevel 1 goto blad

if not exist "%TB%\dayseparator" mkdir "%TB%\dayseparator"
copy /y "%~dp0dayseparator\userChrome.js" "%TB%\dayseparator\userChrome.js" >nul
if errorlevel 1 goto blad
copy /y "%~dp0dayseparator\userChrome.css" "%TB%\dayseparator\userChrome.css" >nul
if errorlevel 1 goto blad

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
echo.
echo  Uwaga: aktualizacja Thunderbirda usuwa te pliki -
echo  po aktualizacji uruchom instalator ponownie.
echo.
pause
exit /b 0

:blad
echo.
echo  BLAD podczas kopiowania plikow.
echo  Sprawdz, czy masz uprawnienia administratora
echo  i czy Thunderbird jest zamkniety.
echo.
pause
exit /b 1
