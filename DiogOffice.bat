@echo off
title DiogOffice
setlocal
set "APP_DIR=%~dp0"
set "PORT=8765"
set "URL=http://localhost:%PORT%"
set "PROFILE=%LOCALAPPDATA%\DiogOffice\browser"
if not defined LOCALAPPDATA set "PROFILE=%USERPROFILE%\.diogoffice-browser"

where python >nul 2>nul
if errorlevel 1 goto ABRIR_LOCAL

curl -s -o nul %URL% 2>nul
if not errorlevel 1 goto ABRIR_APP

start "DiogOffice (servidor local)" /min python -m http.server %PORT% --directory "%APP_DIR%"
ping -n 2 127.0.0.1 >nul
goto ABRIR_APP

:ABRIR_APP
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" goto CHROME
set "EDGE_X86=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE_X86%" goto EDGE
set "EDGE_X64=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE_X64%" goto EDGE64
start "" %URL%
goto FIM

:CHROME
start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app=%URL% --user-data-dir="%PROFILE%" --no-first-run
goto FIM

:EDGE
start "" "%EDGE_X86%" --app=%URL% --user-data-dir="%PROFILE%" --no-first-run
goto FIM

:EDGE64
start "" "%EDGE_X64%" --app="%URL%" --user-data-dir="%PROFILE%" --no-first-run
goto FIM

:ABRIR_LOCAL
start "" "%APP_DIR%index.html"

:FIM
endlocal
