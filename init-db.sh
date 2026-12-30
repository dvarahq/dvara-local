#!/usr/bin/env bash
set -euo pipefail

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
  DO \$\$
  BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'dvara_app') THEN
      CREATE ROLE dvara_app LOGIN PASSWORD '${DB_PASSWORD}' NOSUPERUSER NOBYPASSRLS CREATEROLE;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'agentworks_control_plane') THEN
      CREATE ROLE agentworks_control_plane NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'agentworks_run_plane') THEN
      CREATE ROLE agentworks_run_plane NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'agentworks_fence_owner') THEN
      CREATE ROLE agentworks_fence_owner NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'agentworks_run_control_auditor') THEN
      CREATE ROLE agentworks_run_control_auditor NOLOGIN;
    END IF;
  END
  \$\$;

  GRANT agentworks_fence_owner, agentworks_run_control_auditor TO dvara_app WITH ADMIN OPTION;
  ALTER DATABASE "${POSTGRES_DB}" OWNER TO dvara_app;
  GRANT ALL ON SCHEMA public TO dvara_app;
EOSQL

# Provision dedicated ragworks database with pgvector for Knowledge Hub (`./dvara-local join knowledge`)
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres <<-EOSQL
  SELECT 'CREATE DATABASE ragworks OWNER dvara_app'
  WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ragworks')\gexec
EOSQL

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname ragworks <<-EOSQL
  CREATE EXTENSION IF NOT EXISTS vector;
  GRANT ALL ON SCHEMA public TO dvara_app;
EOSQL
