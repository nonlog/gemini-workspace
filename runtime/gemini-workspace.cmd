@echo off
setlocal
set "APP_DIR=%~dp0"
set "NODE_EXE=D:\Programs\Scoop\apps\nodejs-lts\current\node.exe"
if not exist "%NODE_EXE%" set "NODE_EXE=node.exe"
"%NODE_EXE%" "%APP_DIR%bin\gemini-workspace.js" %*
