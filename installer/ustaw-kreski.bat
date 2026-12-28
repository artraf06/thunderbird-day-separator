@echo off
chcp 65001 >nul
setlocal
title Kolor i grubosc kresek - Thunderbird

echo.
echo  ============================================
echo   Kolor i grubosc kresek miedzy dniami
echo  ============================================
echo.
if exist "%~dp0install.bat" if exist "%~dp0dayseparator\userChrome.js" goto zamkniety
echo  BLAD: najpierw rozpakuj ZIP-a.
echo  Prawy przycisk na pliku ZIP - Wyodrebnij wszystkie,
echo  potem uruchom ustaw-kreski.bat z rozpakowanego folderu.
goto koniec

:zamkniety
tasklist /fi "imagename eq thunderbird.exe" 2>nul | find /i "thunderbird.exe" >nul
if %errorlevel% neq 0 goto kolor
echo  Thunderbird jest uruchomiony.
echo  Zamknij go: Plik - Zakoncz, a potem nacisnij dowolny klawisz.
pause >nul
goto zamkniety

set "PUSTE=0"
:kolor
echo   1 - czarny        5 - czerwony       9 - fioletowy
echo   2 - szary         6 - bordowy       10 - rozowy
echo   3 - niebieski     7 - pomaranczowy  11 - brazowy
echo   4 - granatowy     8 - zielony       12 - turkusowy
echo.
set "NR="
set "KOLOR="
set /p NR="  Wpisz numer koloru i nacisnij Enter: "
if "%NR%"=="1" set "KOLOR=#333333"
if "%NR%"=="2" set "KOLOR=#9e9e9e"
if "%NR%"=="3" set "KOLOR=#1976d2"
if "%NR%"=="4" set "KOLOR=#0d47a1"
if "%NR%"=="5" set "KOLOR=#d32f2f"
if "%NR%"=="6" set "KOLOR=#880e4f"
if "%NR%"=="7" set "KOLOR=#f57c00"
if "%NR%"=="8" set "KOLOR=#388e3c"
if "%NR%"=="9" set "KOLOR=#7b1fa2"
if "%NR%"=="10" set "KOLOR=#e91e63"
if "%NR%"=="11" set "KOLOR=#6d4c41"
if "%NR%"=="12" set "KOLOR=#00897b"
if not "%KOLOR%"=="" goto grubosc
echo.
echo  Nie ma takiego numeru, sprobuj jeszcze raz.
echo.
if "%NR%"=="" set /a PUSTE+=1
if "%PUSTE%"=="5" goto koniec
goto kolor

:grubosc
echo.
set "GR="
set /p GR="  Grubosc od 1 (cienka) do 6 (bardzo gruba), Enter = 3: "
set "PX=3"
if "%GR%"=="1" set "PX=1"
if "%GR%"=="2" set "PX=2"
if "%GR%"=="4" set "PX=4"
if "%GR%"=="5" set "PX=5"
if "%GR%"=="6" set "PX=6"
rem gruba kreska zabiera miejsce mailowi, wiec odstep jest wtedy mniejszy
set "ODSTEP=4"
if "%PX%"=="5" set "ODSTEP=2"
if "%PX%"=="6" set "ODSTEP=2"

set "CSS=%~dp0dayseparator\userChrome.css"
> "%CSS%" echo /* Kreska miedzy dniami: grubosc, rodzaj, kolor */
call :reguly "%CSS%"
>> "%CSS%" echo /* Naglowki grup, gdy wlaczone "Pogrupowane" */
>> "%CSS%" echo #threadTree tr[data-properties~="dummy"] {
>> "%CSS%" echo   border-top: 4px solid #333 !important;
>> "%CSS%" echo   background-color: #ccd6e0 !important;
>> "%CSS%" echo   font-weight: bold !important;
>> "%CSS%" echo }

rem Stary plik z recznej instalacji w profilu ma pierwszenstwo i zaslania
rem ustawienia, wiec dopisujemy nowe takze tam. Kopia: userChrome-kopia.css
set "PROFILE=%APPDATA%\Thunderbird\Profiles"
if exist "%PROFILE%" for /f "delims=" %%P in ('dir /b /ad "%PROFILE%"') do call :profil "%PROFILE%\%%P\chrome"

echo.
echo  Ustawiono: kolor %KOLOR%, grubosc %PX% px.
echo  Teraz instalacja - Windows zapyta o zgode, kliknij TAK.
echo.
call "%~dp0install.bat"
exit /b 0

:koniec
echo.
pause
exit /b 1

:profil
if not exist "%~1\userChrome.css" exit /b 0
findstr /c:"dzien-start" "%~1\userChrome.css" >nul
if errorlevel 1 exit /b 0
if not exist "%~1\userChrome-kopia.css" copy /y "%~1\userChrome.css" "%~1\userChrome-kopia.css" >nul
>> "%~1\userChrome.css" echo.
call :reguly "%~1\userChrome.css"
echo  Poprawiono tez stary plik w profilu.
exit /b 0

:reguly
>> "%~1" echo #threadTree tr.dzien-start ^> td {
>> "%~1" echo   border-top: %PX%px solid %KOLOR% !important;
>> "%~1" echo   padding-top: %ODSTEP%px !important;
>> "%~1" echo }
>> "%~1" echo #threadTree tr.dzien-start .card-container {
>> "%~1" echo   border-top: 1px solid transparent !important;
>> "%~1" echo }
exit /b 0
