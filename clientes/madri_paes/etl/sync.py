import logging
from datetime import datetime
from psycopg2.extras import execute_values
from .connectors import source_conn, pg_conn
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

def fetch_pg_source_batch(table_def: dict, last_value):
    """Lê dados incrementais do Postgres de Origem."""
    pg_table = table_def["pg_name"]
    inc_col = table_def.get("incremental_column")
    full = table_def.get("full_reload", False)
    
    where_clause = table_def.get("where_clause")
    
    if full or last_value is None or inc_col is None:
        sql = f"SELECT * FROM {config.DB_SCHEMA}.{pg_table}"
        if where_clause:
            sql += f" WHERE {where_clause}"
        params = []
    else:
        sql = f"SELECT * FROM {config.DB_SCHEMA}.{pg_table} WHERE {inc_col} > %s"
        if where_clause:
            sql += f" AND ({where_clause})"
        params = [last_value]
        
    with source_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, params)
        columns = [desc[0].lower() for desc in cur.description]
        
        while True:
            rows = cur.fetchmany(config.BATCH_SIZE)
            if not rows:
                break
            yield columns, rows

def upsert_postgres(table_def: dict, columns: list, rows: list) -> tuple[int, int]:
    """UPSERT em lote no Postgres Destino. Retorna (inseridas, atualizadas)."""
    pg_table = f"{config.LOCAL_PG_SCHEMA}.{table_def['pg_name']}"
    
    cols_sql = ", ".join(columns)
    sql = f"INSERT INTO {pg_table} ({cols_sql}) VALUES %s"
    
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
        if table_def.get("full_reload", False):
            with pg_conn() as conn:
                cur = conn.cursor()
                cur.execute(f"TRUNCATE TABLE {config.LOCAL_PG_SCHEMA}.{name} CASCADE")
        
        for columns, rows in fetch_pg_source_batch(table_def, last_value):
            total_read += len(rows)
            ins, upd = upsert_postgres(table_def, columns, rows)
            total_upserted += ins
            
            inc_col = table_def.get("incremental_column")
            if inc_col:
                idx = columns.index(inc_col.lower())
                valid_vals = [r[idx] for r in rows if r[idx] is not None]
                if valid_vals:
                    batch_max = valid_vals[0]
                    for r in valid_vals:
                        if r > batch_max:
                            batch_max = r
                    
                    if max_value_seen is not None:
                        try:
                            # Converte para o mesmo tipo para evitar TypeError
                            if type(batch_max) != type(max_value_seen):
                                comp_val = type(batch_max)(max_value_seen)
                            else:
                                comp_val = max_value_seen
                        except:
                            batch_max = str(batch_max)
                            comp_val = str(max_value_seen)
                    else:
                        comp_val = None

                    if comp_val is None or batch_max > comp_val:
                        max_value_seen = batch_max
                    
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
