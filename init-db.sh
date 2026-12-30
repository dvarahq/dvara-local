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
