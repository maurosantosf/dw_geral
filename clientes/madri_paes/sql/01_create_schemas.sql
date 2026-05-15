-- 01_create_schemas.sql
CREATE SCHEMA IF NOT EXISTS etl_meta;

CREATE TABLE IF NOT EXISTS etl_meta.sync_control (
    table_name VARCHAR(100) PRIMARY KEY,
    last_sync_at TIMESTAMP,
    last_value VARCHAR(255),
    rows_inserted INT DEFAULT 0,
    last_status VARCHAR(20),
    last_error TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS etl_meta.sync_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    started_at TIMESTAMP,
    finished_at TIMESTAMP,
    rows_read INT,
    rows_inserted INT,
    status VARCHAR(20),
    error_message TEXT
);
