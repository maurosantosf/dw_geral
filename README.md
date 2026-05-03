# Data Warehouse Local (Oracle ERP → PostgreSQL + Metabase BI)

Pipeline ETL automatizado que extrai dados de um ERP Oracle e carrega em um Data Warehouse local PostgreSQL, com camada de BI (Metabase) para visualização em tempo real via navegador.

## Arquitetura

```
┌──────────────┐     ┌──────────────────┐     ┌──────────────────┐
│  Oracle ERP  │────▶│  ETL (Python)    │────▶│  PostgreSQL 16   │
│  (via ODBC)  │     │  Upsert / Batch  │     │  Schema:         │
└──────────────┘     └──────────────────┘     │  erp_replica     │
                                               │  etl_meta        │
                                               │  metabase        │
                                               └────────┬─────────┘
                                                        │
                                               ┌────────▼─────────┐
                                               │   Metabase BI    │
                                               │   (porta 3000)   │
                                               └──────────────────┘
```

- **Fonte (Source)**: ERP Oracle (via ODBC DSN `FS`)
- **Destino (Target)**: PostgreSQL 16 (Schema: `erp_replica`)
- **ETL**: Python 3.12 (`pyodbc` + `psycopg2`) com upsert incremental
- **BI**: Metabase (Java 21) com persistência no schema `metabase`
- **Controle**: Metadados de sincronização no schema `etl_meta`

## Estrutura do Projeto

```text
C:\dw-local
├── etl/                    # Pipeline ETL
│   ├── __init__.py
│   ├── config.py           # Variáveis de ambiente (.env)
│   ├── connectors.py       # Conexões Oracle / PostgreSQL
│   ├── sync.py             # Lógica de UPSERT e carga incremental
│   ├── etl_main.py         # Orquestrador e logging
│   └── tables.yaml         # Metadados das 17 tabelas extraídas
├── sql/                    # Scripts DDL
│   ├── 01_create_schemas.sql   # Criação do banco e schemas
│   ├── 02_create_tables.sql    # Tabelas core
│   ├── 02_create_tables_all.sql# Tabelas completas (gerado)
│   └── 02_views.sql            # Views de BI (vw_movimentacoes, vw_financeiro)
├── bi/                     # Servidor Metabase
│   └── start_metabase.bat  # Script de inicialização com variáveis
├── docs/                   # Documentação e planejamento
│   ├── plano.txt           # Plano original de arquitetura
│   ├── task_list_etl.md    # Checklist do pipeline ETL
│   └── task_list_bi.md     # Checklist da implantação BI
├── logs/                   # Logs diários do ETL (auto-gerados)
├── backups/                # Dumps do pg_dump (auto-gerados)
├── .env                    # Credenciais (NÃO VERSIONAR)
├── .gitignore
├── requirements.txt        # Dependências Python
├── gerar_schema.py         # Gerador automático de DDL a partir do Oracle
├── run_etl.bat             # Acionador do ETL
├── run_etl_hidden.vbs      # Wrapper para execução silenciosa (sem janela)
├── backup.bat              # Acionador do backup diário
└── backup_hidden.vbs       # Wrapper para backup silencioso
```

## Views de BI

Duas views prontas para consumo no Metabase ou Power BI:

| View | Descrição |
|------|-----------|
| `vw_movimentacoes` | Notas fiscais × Movimentações × Clientes × Produtos, com colunas calculadas: Peso Médio, Preço/KG, Código de Barras da Embalagem e Filial |
| `vw_financeiro` | Contas a Pagar/Receber com situação (Pago Em Dia, Vencido, etc.), rateio por centro de custo, conciliação e formatação de banco |

## Agendamentos (Windows Task Scheduler)

| Tarefa | Ação | Frequência |
|--------|------|------------|
| `DW_ETL_Sync` | Sincronização incremental Oracle → Postgres | A cada 1 hora |
| `DW_Daily_Backup` | Dump completo do banco `dw_erp` | Diário às 03:00 |
| `DW_Metabase_BI` | Inicia o servidor Metabase na porta 3000 | No boot do Windows |

> Todas as tarefas rodam em segundo plano (via `.vbs`) sem abrir janela de terminal.

## Pré-requisitos

- Windows Server com acesso ODBC ao Oracle ERP
- PostgreSQL 16 instalado localmente
- Python 3.12+
- Java 21 (OpenJDK) para o Metabase

## Instalação e Execução

1. Clone o repositório e navegue até a pasta:
   ```bash
   cd C:\dw-local
   ```
2. Crie o ambiente virtual e instale dependências:
   ```bash
   python -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. Copie `.env.example` para `.env` e preencha as credenciais do Oracle DSN.
4. Execute a carga inicial:
   ```bash
   python -m etl.etl_main
   ```
5. Acesse o Metabase em `http://localhost:3000` (ou `http://IP_DA_VPS:3000`).

## Acesso ao BI (Metabase)

- **URL Local**: `http://localhost:3000`
- **URL Remota**: `http://IP_DA_VPS:3000`
- **Banco de dados**: PostgreSQL `dw_erp`, usuário `postgres`
- **Porta do Firewall**: TCP 3000 (liberada)
