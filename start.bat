@echo off
rem Serves this folder at http://localhost:8137/ and opens it in your browser.
rem (Browsers only allow the camera on localhost or https, not on a double-clicked file.)
cd /d "%~dp0"
echo Aether Strings is running at http://localhost:8137/  -  close this window to stop.
start "" /b cmd /c "ping -n 2 127.0.0.1 >nul & start http://localhost:8137/"
where python >nul 2>nul
if %errorlevel%==0 (python -m http.server 8137 --bind 127.0.0.1) else (py -m http.server 8137 --bind 127.0.0.1)
