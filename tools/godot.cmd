@echo off
setlocal
cd /d "%~dp0.."
if not defined GODOT_BIN if exist ".tools\Godot_v4.8-stable_win64_console.exe" set "GODOT_BIN=%CD%\.tools\Godot_v4.8-stable_win64_console.exe"
if not defined GODOT_BIN set "GODOT_BIN=godot.exe"
if /i "%~1"=="check" goto check
if /i "%~1"=="edit" goto edit
echo Usage: tools\godot.cmd edit^|check
exit /b 2

:check
cd tools
"%GODOT_BIN%" --headless --script check.gd
exit /b %errorlevel%

:edit
"%GODOT_BIN%" --editor --path .
exit /b %errorlevel%
