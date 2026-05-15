import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy import text

tables = [
    'financeirolancamento', 'contacorrentelancamento', 'contacorrente', 
    'pagamento', 'operacao', 'entidade', 'financeiro', 
    'tipodocumentofinanceiro', 'notafiscal', 'planocontas'
]

src = create_engine("postgresql://madri:QsX%239*!C@compucenter-getcard07.getcard.uniplusweb.com:5432/uniplusweb_16879613000180")
dst = create_engine("postgresql://postgres:postgres@localhost:5432/dw_madri_paes")

for t in tables:
    print(f"Criando tabela {t}...")
    df = pd.read_sql(f"SELECT * FROM public.{t} LIMIT 100", src)
    df.to_sql(t, dst, if_exists='replace', index=False)
    # Truncate after creating with correct types
    with dst.connect() as con:
        con.execute(text(f"TRUNCATE TABLE {t}"))
        con.commit()
    print(f"Tabela {t} criada com sucesso.")
