Option Explicit
Dim fso, shell, appDir, cmdPath
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
appDir = fso.GetParentFolderName(WScript.ScriptFullName)
cmdPath = fso.BuildPath(appDir, "run-serve.cmd")
shell.CurrentDirectory = appDir
' Hide the console at process creation and wait so Task Scheduler tracks running state and failure restarts.
WScript.Quit shell.Run("cmd.exe /c """ & cmdPath & """", 0, True)
