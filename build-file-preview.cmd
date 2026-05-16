@echo off
setlocal
cd /d "%~dp0"
echo Building portable file preview...
C:\agent4\tools\node-v20.19.5-win-x64\npm.cmd run build:file-preview
if errorlevel 1 exit /b %errorlevel%
echo.
echo Portable preview ready:
echo %~dp0file-preview\index.html
echo.
