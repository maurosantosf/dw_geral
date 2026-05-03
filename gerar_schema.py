import os
import yaml
import pyodbc
import psycopg2
from datetime import datetime
import decimal

from etl.config import config

def get_pg_type(pyodbc_type):
    if pyodbc_type == int:
        return 'BIGINT'
    elif pyodbc_type == float or pyodbc_type == decimal.Decimal:
        return 'NUMERIC'
    elif pyodbc_type == datetime:
        return 'TIMESTAMP'
    elif pyodbc_type == bool:
        return 'BOOLEAN'
    else:
        # Default to TEXT for str, bytes, and any unknown types
        return 'TEXT'

def main():
    with open("etl/tables.yaml", "r", encoding="utf-8") as f:
        tables = yaml.safe_load(f)["tables"]

    conn_ora = pyodbc.connect(config.oracle_conn_string, readonly=True)
    cur_ora = conn_ora.cursor()

    conn_pg = psycopg2.connect(config.pg_dsn)
    cur_pg = conn_pg.cursor()
    
    cur_pg.execute(f"SET search_path TO {config.PG_SCHEMA}")

    for t in tables:
        oracle_name = t['oracle_name']
        pg_name = t['pg_name']
        pks = [pk.lower() for pk in t.get('primary_key', [])]
        
        try:
            # Pega schema real direto do banco
            cur_ora.execute(f"SELECT * FROM {oracle_name} WHERE 1=0")
            columns = []
            for desc in cur_ora.description:
                col_name = desc[0].lower()
                col_type = get_pg_type(desc[1])
                
                if col_name in pks:
                    columns.append(f"{col_name} {col_type} PRIMARY KEY")
                else:
                    columns.append(f"{col_name} {col_type}")
                    
            cols_def = ",\n    ".join(columns)
            ddl = f"DROP TABLE IF EXISTS {pg_name} CASCADE;\nCREATE TABLE {pg_name} (\n    {cols_def}\n);"
            
            cur_pg.execute(ddl)
            print(f"Tabela {pg_name} criada com sucesso a partir do Oracle.")
        except Exception as e:
            print(f"Erro ao criar tabela {pg_name}: {e}")

    conn_pg.commit()
    conn_pg.close()
    conn_ora.close()
    print("Migração de schema finalizada!")

if __name__ == '__main__':
    main()
