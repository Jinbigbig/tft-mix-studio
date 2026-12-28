@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title TFT Mix Studio - Original BGM
cd /d "%~dp0"
set "PORT=8765"
set "URL=http://127.0.0.1:%PORT%/index.html"

echo ============================================================
echo   TFT MIX STUDIO - ORIGINAL BGM  (S10 29 / S19 46 tracks)
echo ============================================================
echo.

if not exist "%~dp0index.html" (
  echo [ERROR] index.html not found. Keep this file in the project root.
  pause
  exit /b 1
)

rem ---- If local server is already running, just open the page ----
powershell -NoProfile -Command "try{$r=Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 '%URL%'; if($r.StatusCode -eq 200){exit 0}else{exit 1}}catch{exit 1}" >nul 2>nul
if %errorlevel%==0 (
  start "" "%URL%"
  goto :done
)

rem ---- Locate a REAL Python (PATH may hold the Windows Store stub) ----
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
if not defined PY (
  for /d %%D in ("C:\Python3*") do (
    if exist "%%D\python.exe" set "PY=%%D\python.exe"
  )
)
if not defined PY (
  echo [WARN] No usable Python found.
  echo        Opening index.html in file mode. In the page, click the top-right
  echo        "选择音乐文件夹" button and choose the library folder to load tracks.
  echo.
  start "" "%~dp0index.html"
  goto :done
)

echo [start] Python: %PY%
start "TFT-Mix-Studio-Server" /min "%PY%" "%~dp0serve.py" %PORT%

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
echo.
echo [done] Page opened in the default browser.
echo        Server window: "TFT-Mix-Studio-Server" (close it to stop the server).
endlocal
