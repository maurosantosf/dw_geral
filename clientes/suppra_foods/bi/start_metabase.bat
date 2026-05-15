@echo off
cd /d C:\dw-local\bi

:: Variaveis do Banco de Dados Interno do Metabase (usando o dw_erp)
set MB_DB_TYPE=postgres
set MB_DB_DBNAME=dw_erp
set MB_DB_PORT=5432
set MB_DB_USER=postgres
set MB_DB_PASS=postgres
set MB_DB_HOST=localhost

echo Iniciando o servidor Metabase...
"C:\Program Files\Microsoft\jdk-21.0.10.7-hotspot\bin\java.exe" -jar metabase.jar > metabase.log 2>&1
