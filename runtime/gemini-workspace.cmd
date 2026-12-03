@echo off
setlocal
set "APP_DIR=%~dp0"
set "NODE_EXE=D:\Programs\Scoop\apps\nodejs-lts\current\node.exe"
if not exist "%NODE_EXE%" set "NODE_EXE=node.exe"
"%NODE_EXE%" --import "%APP_DIR%bin\silence-sqlite-warning.js" "%APP_DIR%dist\cli.js" %*
