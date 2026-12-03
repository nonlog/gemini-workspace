@echo off
setlocal
if not exist "%USERPROFILE%\.gemini-workspace\logs" mkdir "%USERPROFILE%\.gemini-workspace\logs"
set "APP_DIR=%~dp0"
if "%APP_DIR:~-1%"=="\" set "APP_DIR=%APP_DIR:~0,-1%"
cd /d "%APP_DIR%"
set "NODE_EXE=D:\Programs\Scoop\apps\nodejs-lts\current\node.exe"
if not exist "%NODE_EXE%" set "NODE_EXE=node.exe"
"%NODE_EXE%" --import ./bin/silence-sqlite-warning.js ./dist/cli.js serve >> "%USERPROFILE%\.gemini-workspace\logs\gemini-workspace.out.log" 2>> "%USERPROFILE%\.gemini-workspace\logs\gemini-workspace.err.log"
