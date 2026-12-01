Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
repoDir = fso.GetParentFolderName(fso.GetParentFolderName(WScript.ScriptFullName))
WshShell.CurrentDirectory = repoDir
WshShell.Run "cmd /c if exist .venv\Scriptsctivate.bat (call .venv\Scriptsctivate.bat) && python -m gateway.cli start", 0, False
