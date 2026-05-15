CREATE DATABASE dw_erp
    WITH ENCODING = 'UTF8'
    LC_COLLATE = 'Portuguese_Brazil.1252'
    LC_CTYPE = 'Portuguese_Brazil.1252'
    TEMPLATE = template0;

\c dw_erp
CREATE SCHEMA IF NOT EXISTS erp_replica;
CREATE SCHEMA IF NOT EXISTS etl_meta;

-- Tabela de controle de sync
CREATE TABLE etl_meta.sync_control (
    table_name      TEXT PRIMARY KEY,
    last_sync_at    TIMESTAMP NOT NULL,
    last_value      TEXT,           -- valor max da coluna incremental
    rows_inserted   BIGINT DEFAULT 0,
    rows_updated    BIGINT DEFAULT 0,
    last_status     TEXT,           -- 'OK' | 'ERROR'
    last_error      TEXT,
    updated_at      TIMESTAMP DEFAULT NOW()
);

CREATE TABLE etl_meta.sync_log (
    id              BIGSERIAL PRIMARY KEY,
    table_name      TEXT NOT NULL,
    started_at      TIMESTAMP NOT NULL,
    finished_at     TIMESTAMP,
    rows_read       BIGINT,
    rows_inserted   BIGINT,
    rows_updated    BIGINT,
    status          TEXT,
    error_message   TEXT
);
