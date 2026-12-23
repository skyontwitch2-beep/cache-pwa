@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if not errorlevel 1 (
  start "Cache local web server" py -m http.server 8765 --bind 127.0.0.1
  goto open
)

where python >nul 2>nul
if errorlevel 1 (
  echo Python is required for the local installer path.
  echo Alternatively, host this folder on any HTTPS website.
  pause
  exit /b 1
)
start "Cache local web server" python -m http.server 8765 --bind 127.0.0.1

:open
timeout /t 2 /nobreak >nul
start "" http://localhost:8765/
echo Keep the "Cache local web server" window open while using Cache.
endlocal
