@echo off
cd /d C:\Projetos\dw-local_raw\clientes\suppra_foods
echo Iniciando sincronizacao ETL...
call ..\..\.venv\Scripts\activate.bat
python -m etl.etl_main
