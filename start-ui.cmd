@echo off
cd /d "%~dp0"
REM Start the backend server in the background
start "" cmd /c "cd playwright-ui\backend && node server.js"
REM Wait a moment for the server to start
timeout /t 2 >nul
REM Open the frontend in the default browser
start "" playwright-ui\frontend\index.html 
