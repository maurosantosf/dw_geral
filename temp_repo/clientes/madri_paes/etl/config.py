import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    # Origem
    DB_HOST = os.getenv("DB_HOST")
    DB_PORT = int(os.getenv("DB_PORT", 5432))
    DB_NAME = os.getenv("DB_NAME")
    DB_USER = os.getenv("DB_USER")
    DB_PASSWORD = os.getenv("DB_PASSWORD")
    DB_SCHEMA = os.getenv("DB_SCHEMA", "public")

    # Destino Local
    LOCAL_PG_HOST = os.getenv("LOCAL_PG_HOST", "localhost")
    LOCAL_PG_PORT = int(os.getenv("LOCAL_PG_PORT", 5432))
    LOCAL_PG_DATABASE = os.getenv("LOCAL_PG_DATABASE", "dw_madri_paes")
    LOCAL_PG_USER = os.getenv("LOCAL_PG_USER", "postgres")
    LOCAL_PG_PASSWORD = os.getenv("LOCAL_PG_PASSWORD", "postgres")
    LOCAL_PG_SCHEMA = os.getenv("LOCAL_PG_SCHEMA", "public")

    LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO")
    BATCH_SIZE = int(os.getenv("BATCH_SIZE", 5000))

    @property
    def source_dsn(self):
        return (
            f"host={self.DB_HOST} port={self.DB_PORT} "
            f"dbname={self.DB_NAME} user={self.DB_USER} "
            f"password={self.DB_PASSWORD}"
        )

    @property
    def target_dsn(self):
        return (
            f"host={self.LOCAL_PG_HOST} port={self.LOCAL_PG_PORT} "
            f"dbname={self.LOCAL_PG_DATABASE} user={self.LOCAL_PG_USER} "
            f"password={self.LOCAL_PG_PASSWORD}"
        )

config = Config()
