import logging
from datetime import datetime
from psycopg2.extras import execute_values
from .connectors import oracle_conn, pg_conn
from .config import config

log = logging.getLogger(__name__)

def get_last_sync_value(table_name: str) -> str | datetime | None:
    """Lê último valor da coluna incremental sincronizado."""
    with pg_conn() as conn:
        cur = conn.cursor()
        cur.execute(
            "SELECT last_value FROM etl_meta.sync_control WHERE table_name = %s",
            (table_name,)
        )
        row = cur.fetchone()
        val = row[0] if row else None
        if val:
            try:
                return datetime.fromisoformat(str(val))
            except ValueError:
                return val
        return None

def fetch_oracle_batch(table_def: dict, last_value):
    """Lê dados incrementais do Oracle."""
    oracle_table = table_def["oracle_name"]
    inc_col = table_def.get("incremental_column")
    full = table_def.get("full_reload", False)
    
    if full or last_value is None or inc_col is None:
        sql = f"SELECT * FROM {oracle_table}"
        params = []
    else:
        # Se for timestamp no postgres, a lógica precisa comparar
        sql = f"SELECT * FROM {oracle_table} WHERE {inc_col} > ?"
        params = [last_value]
        
    with oracle_conn() as conn:
        cur = conn.cursor()
        # Força ponto decimal na sessão para evitar
        # que o driver ODBC interprete ',' como separador de milhar
        cur.execute("ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,'")
        cur.execute(sql, params)
        columns = [desc[0].lower() for desc in cur.description]
        
        while True:
            rows = cur.fetchmany(config.BATCH_SIZE)
            if not rows:
                break
            yield columns, rows

def upsert_postgres(table_def: dict, columns: list, rows: list) -> tuple[int, int]:
    """UPSERT em lote no Postgres. Retorna (inseridas, atualizadas)."""
    pg_table = f"{config.PG_SCHEMA}.{table_def['pg_name']}"
    
    # Validação para chaves primárias
    if not table_def.get("primary_key"):
        # Sem PK (full reload sem upsert - apaga tudo e insere)
        cols_sql = ", ".join(columns)
        values_placeholder = "%s"
        sql = f"INSERT INTO {pg_table} ({cols_sql}) VALUES %s"
        with pg_conn() as conn:
            cur = conn.cursor()
            execute_values(cur, sql, rows, page_size=config.BATCH_SIZE)
            affected = cur.rowcount
        return affected, 0
    
    pks = [pk.lower() for pk in table_def["primary_key"]]
    update_cols = [c for c in columns if c not in pks]
    cols_sql = ", ".join(columns)
    
    if not update_cols:
        # Tabela só com a PK, ignorar updates se já existe
        pk_sql = ", ".join(pks)
        sql = f"""
            INSERT INTO {pg_table} ({cols_sql})
            VALUES %s
            ON CONFLICT ({pk_sql}) DO NOTHING
        """
    else:
        update_sql = ", ".join(f"{c} = EXCLUDED.{c}" for c in update_cols)
        pk_sql = ", ".join(pks)
        sql = f"""
            INSERT INTO {pg_table} ({cols_sql})
            VALUES %s
            ON CONFLICT ({pk_sql}) DO UPDATE SET {update_sql}
        """
        
    with pg_conn() as conn:
        cur = conn.cursor()
        execute_values(cur, sql, rows, page_size=config.BATCH_SIZE)
        affected = cur.rowcount
        
    return affected, 0

def sync_table(table_def: dict):
    name = table_def["pg_name"]
    started = datetime.now()
    log.info(f"[{name}] Iniciando sync...")
    
    last_value = get_last_sync_value(name)
    total_read = total_upserted = 0
    max_value_seen = last_value
    
    try:
        # Limpa se for full_reload (opcional, dependendo do design, mas vamos truncar)
        if table_def.get("full_reload", False):
            with pg_conn() as conn:
                cur = conn.cursor()
                cur.execute(f"TRUNCATE TABLE {config.PG_SCHEMA}.{name}")
        
        for columns, rows in fetch_oracle_batch(table_def, last_value):
            total_read += len(rows)
            ins, upd = upsert_postgres(table_def, columns, rows)
            total_upserted += ins
            
            # rastrear novo max do incremental
            inc_col = table_def.get("incremental_column")
            if inc_col:
                idx = columns.index(inc_col.lower())
                valid_vals = [r[idx] for r in rows if r[idx] is not None]
                if valid_vals:
                    batch_max = max(valid_vals)
                    if max_value_seen is None or batch_max > max_value_seen:
                        max_value_seen = batch_max
                    
        # atualiza controle
        with pg_conn() as conn:
            cur = conn.cursor()
            cur.execute("""
                INSERT INTO etl_meta.sync_control
                    (table_name, last_sync_at, last_value, rows_inserted, last_status, updated_at)
                VALUES (%s, %s, %s, %s, 'OK', NOW())
                ON CONFLICT (table_name) DO UPDATE SET
                    last_sync_at = EXCLUDED.last_sync_at,
                    last_value = EXCLUDED.last_value,
                    rows_inserted = sync_control.rows_inserted + EXCLUDED.rows_inserted,
                    last_status = 'OK',
                    last_error = NULL,
                    updated_at = NOW()
            """, (name, started, str(max_value_seen) if max_value_seen else None,
                  total_upserted))
            
            cur.execute("""
                INSERT INTO etl_meta.sync_log
                    (table_name, started_at, finished_at, rows_read, rows_inserted, status)
                VALUES (%s, %s, NOW(), %s, %s, 'OK')
            """, (name, started, total_read, total_upserted))
            
        log.info(f"[{name}] OK — lidas={total_read} upserts={total_upserted}")
        
    except Exception as e:
        log.exception(f"[{name}] FALHOU: {e}")
        with pg_conn() as conn:
            cur = conn.cursor()
            cur.execute("""
                INSERT INTO etl_meta.sync_log
                    (table_name, started_at, finished_at, rows_read, status, error_message)
                VALUES (%s, %s, NOW(), %s, 'ERROR', %s)
            """, (name, started, total_read, str(e)[:1000]))
        raise
