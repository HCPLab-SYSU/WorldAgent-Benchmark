@echo off
setlocal DisableDelayedExpansion
if not exist "%~dp0EbonyManor.exe" goto incomplete
if not exist "%~dp0EbonyManor.pck" goto incomplete
start "" "%~dp0EbonyManor.exe" -- --windowed --lang=en --voice=en
exit /b %errorlevel%

:incomplete
echo Extract all files from the Windows game archive before starting the game.
pause
exit /b 1
