@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title TFT Mix Studio - Remix Rumble Stage
cd /d "%~dp0"
set "PORT=8765"
set "URL=http://127.0.0.1:%PORT%/stage.html"

if not exist "%~dp0stage.html" (
  echo [ERROR] stage.html not found. Keep this file in the project root.
  pause
  exit /b 1
)
if not exist "%~dp0data\set10-data.js" (
  echo [ERROR] data\set10-data.js not found.
  pause
  exit /b 1
)

rem ---- If the local server is already running, just open the page ----
powershell -NoProfile -Command "try{$r=Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 '%URL%'; if($r.StatusCode -eq 200){exit 0}else{exit 1}}catch{exit 1}" >nul 2>nul
if %errorlevel%==0 (
  start "" "%URL%"
  goto :done
)

rem ---- Locate a real Python (PATH may hold the Windows Store stub) ----
set "PY="
if exist "%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe" (
  set "PY=%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe"
)
if not defined PY (
  for /f "delims=" %%P in ('where python 2^>nul') do (
    echo %%P | findstr /i "WindowsApps" >nul
    if errorlevel 1 (
      "%%P" -c "import sys" >nul 2>nul
      if not errorlevel 1 set "PY=%%P"
    )
  )
)
if not defined PY (
  for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do (
    if exist "%%D\python.exe" set "PY=%%D\python.exe"
  )
)

rem ---- Start server: real Python if available, otherwise pure PowerShell ----
if defined PY (
  start "TFT-Mix-Studio-Server" /min "%PY%" "%~dp0serve.py" %PORT%
) else (
  if exist "%~dp0tools\serve.ps1" (
    start "TFT-Mix-Studio-Server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\serve.ps1" -Port %PORT%
  ) else (
    echo [ERROR] No usable Python and tools\serve.ps1 is missing.
    pause
    exit /b 1
  )
)

set /a TRY=0
:wait
set /a TRY+=1
powershell -NoProfile -Command "try{$r=Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 '%URL%'; if($r.StatusCode -eq 200){exit 0}else{exit 1}}catch{exit 1}" >nul 2>nul
if %errorlevel%==0 goto :opened
if !TRY! lss 15 (
  timeout /t 1 >nul
  goto :wait
)
echo [WARN] Server did not respond in time; opening the page anyway.
:opened
start "" "%URL%"

:done
endlocal
