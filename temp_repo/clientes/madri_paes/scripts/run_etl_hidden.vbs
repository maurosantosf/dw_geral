Set WshShell = CreateObject("WScript.Shell")
WshShell.Run chr(34) & "C:\Projetos\dw-local_raw\clientes\madri_paes\scripts\run_etl.bat" & Chr(34), 0
Set WshShell = Nothing
