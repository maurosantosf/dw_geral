import psycopg2
from contextlib import contextmanager
from .config import config

@contextmanager
def source_conn():
    conn = psycopg2.connect(config.source_dsn)
    try:
        yield conn
    finally:
        conn.close()

@contextmanager
def pg_conn():
    conn = psycopg2.connect(config.target_dsn)
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
