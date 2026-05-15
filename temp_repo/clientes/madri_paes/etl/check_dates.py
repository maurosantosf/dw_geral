import psycopg2
import os
from dotenv import load_dotenv

load_dotenv("../.env")

dsn = f"host={os.getenv('DB_HOST')} port={os.getenv('DB_PORT')} dbname={os.getenv('DB_NAME')} user={os.getenv('DB_USER')} password={os.getenv('DB_PASSWORD')}"

with psycopg2.connect(dsn) as conn:
    with conn.cursor() as cur:
        tables = [
            'financeirolancamento', 'contacorrentelancamento', 'pagamento', 
            'operacao', 'financeiro', 'notafiscal'
        ]
        for t in tables:
            cur.execute(f"SELECT column_name, data_type FROM information_schema.columns WHERE table_name = '{t}' AND data_type IN ('date', 'timestamp without time zone', 'timestamp with time zone')")
            cols = cur.fetchall()
            print(f"Tabela: {t}")
            for c in cols:
                print(f"  - {c[0]} ({c[1]})")
