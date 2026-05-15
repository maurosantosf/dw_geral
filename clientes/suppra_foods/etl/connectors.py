import pyodbc
import psycopg2
from contextlib import contextmanager
from .config import config

@contextmanager
def oracle_conn():
    conn = pyodbc.connect(config.oracle_conn_string, readonly=True)
    try:
        yield conn
    finally:
        conn.close()

@contextmanager
def pg_conn():
    conn = psycopg2.connect(config.pg_dsn)
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
