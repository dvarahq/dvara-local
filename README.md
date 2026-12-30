# dvara-local

One-command local evaluation and development distribution for the **DVARA Enterprise AI Agent Platform** — running **AI Gateway**, **Flightdeck** (with Agent Studio, MCP Studio, and Knowledge Hub Studio), PostgreSQL, and optional **AgentRun**, **MCPRun**, and **Knowledge Hub** runtimes on your laptop or VM with Docker.

> **Note:** `dvara-local` is designed strictly for local development, prototyping, and evaluation — **not for production use**.

## One-line install

```bash
curl -fsSL https://get.dvarahq.com/local | sh
```

### Inspectable tarball alternative

```bash
curl -fsSLO https://github.com/dvarahq/dvara-local/releases/latest/download/dvara-local.tar.gz
tar -xzf dvara-local.tar.gz && cd dvara-local && ./dvara-local up
```

The `./dvara-local up` launcher automatically:
1. Generates unique local secrets in `.env`.
2. Prompts to paste your `DVARA-` evaluation licence key, or submit a request via [docs.dvarahq.com/request-license](https://docs.dvarahq.com/request-license) (evaluation keys are issued by email, usually the same business day, and can be pasted into Flightdeck at `http://localhost:8090` once delivered).
3. Pulls the public `ghcr.io/dvarahq/...` images and waits for Flightdeck and AI Gateway to become healthy.

## Local endpoints

- **Flightdeck UI & Studios:** `http://localhost:8090`
- **AI Gateway (`/v1`, `/mcp`, `/a2a`, `/v1/knowledge/search`):** `http://localhost:8080`
- **With `--all` (`./dvara-local up --all`):**
  - **AgentRun:** `http://localhost:8082`
  - **MCPRun:** `http://localhost:8083`
  - **Knowledge Hub (`kb-ingest` / `kb-query`):** `http://localhost:8084` / `http://localhost:8085`

## Commands

```bash
./dvara-local up          # Start Flightdeck, AI Gateway, and PostgreSQL
./dvara-local up --all    # Also start AgentRun, MCPRun, and Knowledge Hub
./dvara-local status      # Show container health
./dvara-local logs        # Tail logs
./dvara-local down        # Stop containers (keeps local data)
./dvara-local reset       # Stop containers and wipe local volumes
```

## Documentation

Full platform documentation: [docs.dvarahq.com](https://docs.dvarahq.com).
