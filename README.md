# dvara-local

One-command local evaluation and development distribution for the **DVARA Enterprise AI Agent Platform** — packaging **AI Gateway**, **Flightdeck** (with Agent Studio, MCP Studio, and Knowledge Hub Studio), **AgentRun**, **MCPRun**, **Knowledge Hub**, and PostgreSQL on a single laptop or VM using Docker.

> **Note:** `dvara-local` is designed strictly for local development, prototyping, and evaluation — **not for production use**.

## Quickstart

1. Request a platform evaluation licence at [docs.dvarahq.com/request-license](https://docs.dvarahq.com/request-license).
2. Export your key (or place it in `.env`):

```bash
export DVARA_LICENSE_KEY="DVARA-..."
docker compose up -d
```

Once started:
- **Flightdeck UI (and Studios):** `http://localhost:8090`
- **AI Gateway (`/v1`, `/mcp`, `/a2a`, `/v1/knowledge/search`):** `http://localhost:8080`
- **AgentRun:** `http://localhost:8082`
- **MCPRun:** `http://localhost:8083`
- **Knowledge Hub (`kb-ingest` / `kb-query`):** `http://localhost:8084` / `http://localhost:8085`

## Documentation

See the full platform documentation at [docs.dvarahq.com](https://docs.dvarahq.com).
