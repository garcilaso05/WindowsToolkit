Set sh = CreateObject("Shell.Application")
Set fso = CreateObject("Scripting.FileSystemObject")
appDir = fso.GetParentFolderName(WScript.ScriptFullName)
powerShell = "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe"
script = appDir & "\SysinternalsHub.ps1"
sh.ShellExecute powerShell, "-NoProfile -STA -ExecutionPolicy Bypass -File """ & script & """", appDir, "runas", 0
