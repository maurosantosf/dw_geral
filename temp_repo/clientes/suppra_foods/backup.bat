@echo off
echo Iniciando Backup do Data Warehouse...
set PGPASSWORD=postgres
set BACKUP_DIR=C:\dw-local\backups

:: Pegar a data no formato YYYYMMDD (cuidado com regional settings, melhor usar wmic)
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
set DATE_STR=%datetime:~0,8%

"C:\Program Files\PostgreSQL\16\bin\pg_dump.exe" -U postgres -h localhost -d dw_erp -F c -f "%BACKUP_DIR%\dw_erp_%DATE_STR%.backup"

echo Backup finalizado!
echo Removendo backups com mais de 7 dias...
forfiles /p "%BACKUP_DIR%" /s /m *.backup /D -7 /C "cmd /c del @path" 2>nul
exit 0
