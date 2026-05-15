@echo off
cd /d C:\Projetos\dw-local_raw\clientes\madri_paes
echo Iniciando sincronizacao ETL Madri Paes...
call ..\..\.venv\Scripts\activate.bat
python -m etl.etl_main
