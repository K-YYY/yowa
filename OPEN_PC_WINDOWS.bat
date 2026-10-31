@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>&1
if not errorlevel 1 goto USE_PY
where python >nul 2>&1
if not errorlevel 1 goto USE_PYTHON
echo Python not found. Opening index.html directly in the default browser.
start "" "%~dp0index.html"
pause
exit /b 0
:USE_PY
start "YOWA local server" cmd /k "py -3 -m http.server 8787 --bind 127.0.0.1"
goto OPEN_BROWSER
:USE_PYTHON
start "YOWA local server" cmd /k "python -m http.server 8787 --bind 127.0.0.1"
:OPEN_BROWSER
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8787/index.html"
echo Browser URL: http://127.0.0.1:8787/index.html
echo Close the newly opened 'YOWA local server' window to stop the server.
pause
