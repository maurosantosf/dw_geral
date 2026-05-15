Set WshShell = CreateObject("WScript.Shell")
WshShell.Run chr(34) & "C:\dw-local\backup.bat" & Chr(34), 0
Set WshShell = Nothing
