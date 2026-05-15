import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    ORACLE_DSN = os.getenv("ORACLE_DSN")
    ORACLE_USER = os.getenv("ORACLE_USER")
    ORACLE_PASSWORD = os.getenv("ORACLE_PASSWORD")

    PG_HOST = os.getenv("PG_HOST", "localhost")
    PG_PORT = int(os.getenv("PG_PORT", 5432))
    PG_DATABASE = os.getenv("PG_DATABASE", "dw_erp")
    PG_USER = os.getenv("PG_USER", "postgres")
    PG_PASSWORD = os.getenv("PG_PASSWORD")
    PG_SCHEMA = os.getenv("PG_SCHEMA", "erp_replica")

    LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO")
    BATCH_SIZE = int(os.getenv("BATCH_SIZE", 5000))

    @property
    def pg_dsn(self):
        return (
            f"host={self.PG_HOST} port={self.PG_PORT} "
            f"dbname={self.PG_DATABASE} user={self.PG_USER} "
            f"password={self.PG_PASSWORD}"
        )

    @property
    def oracle_conn_string(self):
        return (
            f"DSN={self.ORACLE_DSN};"
            f"UID={self.ORACLE_USER};"
            f"PWD={self.ORACLE_PASSWORD};"
        )

config = Config()
