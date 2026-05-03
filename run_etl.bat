@echo off
cd /d C:\dw-local
echo Iniciando sincronizacao ETL...
call .venv\Scripts\activate.bat
python -m etl.etl_main
