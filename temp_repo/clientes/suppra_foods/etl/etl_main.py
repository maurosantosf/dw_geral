import logging
import sys
import yaml
from pathlib import Path
from datetime import datetime
from etl.sync import sync_table
from etl.config import config

def setup_logging():
    log_dir = Path("logs")
    log_dir.mkdir(exist_ok=True)
    log_file = log_dir / f"etl_{datetime.now():%Y%m%d}.log"
    
    logging.basicConfig(
        level=config.LOG_LEVEL,
        format="%(asctime)s [%(levelname)s] %(name)s - %(message)s",
        handlers=[
            logging.FileHandler(log_file, encoding="utf-8"),
            logging.StreamHandler(sys.stdout),
        ],
    )

def load_tables():
    with open("etl/tables.yaml", "r", encoding="utf-8") as f:
        return yaml.safe_load(f)["tables"]

def main():
    setup_logging()
    log = logging.getLogger("etl_main")
    log.info("=" * 60)
    log.info(f"ETL iniciado - {datetime.now()}")
    
    tables = [t for t in load_tables() if t.get("enabled", True)]
    failures = 0
    
    for table_def in tables:
        try:
            sync_table(table_def)
        except Exception:
            failures += 1
            # continua para outras tabelas
            
    log.info(f"ETL finalizado - {len(tables)} tabelas, {failures} falhas")
    sys.exit(1 if failures > 0 else 0)

if __name__ == "__main__":
    main()
