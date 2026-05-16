@echo off
setlocal
cd /d "%~dp0"
echo Building static export...
C:\agent4\tools\node-v20.19.5-win-x64\npm.cmd run build:static
if errorlevel 1 exit /b %errorlevel%
echo.
echo Starting static server on http://127.0.0.1:3000
echo Keep this window open while previewing the site.
echo.
C:\agent4\tools\node-v20.19.5-win-x64\npm.cmd run start:static
