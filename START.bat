@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
 echo Install Node.js 18+ from https://nodejs.org/ and run START.bat again.
 pause
 exit /b 1
)
start "MLBB server" cmd /k node server.js
timeout /t 2 /nobreak >nul
start "" http://localhost:3000/
