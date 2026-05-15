# Task List — Pipeline ETL

- [x] **Fase 1: Infraestrutura**
  - [x] Instalar PostgreSQL 16 e criar banco `dw_erp`
  - [x] Criar schemas `erp_replica` e `etl_meta`
  - [x] Criar tabelas de controle (`sync_control`, `sync_log`)

- [x] **Fase 2: ETL Core**
  - [x] Implementar conexão Oracle (pyodbc) e PostgreSQL (psycopg2)
  - [x] Implementar lógica de UPSERT incremental com `ON CONFLICT`
  - [x] Configurar 17 tabelas no `tables.yaml`
  - [x] Corrigir tratamento de datas para evitar ORA-01861
  - [x] Ajustar Primary Keys (MSMOV, MSNF)

- [x] **Fase 3: Automação**
  - [x] Criar `run_etl.bat` e agendar no Task Scheduler (horário)
  - [x] Criar `backup.bat` e agendar backup diário às 03:00
  - [x] Converter execução para modo silencioso (`.vbs` wrappers)

# Task List — Camada de BI (Metabase)

- [x] **Fase 1: Instalação**
  - [x] Instalar Java 21 (OpenJDK) via Chocolatey
  - [x] Baixar `metabase.jar` na pasta `bi/`
  - [x] Criar schema `metabase` no PostgreSQL para persistência

- [x] **Fase 2: Configuração**
  - [x] Criar `start_metabase.bat` com variáveis de ambiente
  - [x] Liberar porta TCP 3000 no Windows Firewall
  - [x] Agendar inicialização automática no boot (Task Scheduler)

- [x] **Fase 3: Views de BI**
  - [x] Criar `vw_movimentacoes` (Oracle → Postgres, com coluna Filial)
  - [x] Criar `vw_financeiro` (Oracle → Postgres, com Conciliação e Banco)
  - [x] Corrigir JOINs para incluir todas as filiais e operações (LEFT JOIN)

- [x] **Fase 4: Correção de Dados Decimais**
  - [x] Diagnosticar distorção de valores numéricos (peso, preço, quantidade)
  - [x] Identificar causa raiz: conflito NLS Oracle (`,`) vs Driver ODBC (`.`)
  - [x] Aplicar `ALTER SESSION SET NLS_NUMERIC_CHARACTERS` no `sync.py`
  - [x] Re-sincronizar 100% das tabelas com dados corretos

