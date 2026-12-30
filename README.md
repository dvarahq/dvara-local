# dvara-local

One-command local evaluation and development stack for the **DVARA Enterprise AI Agent Platform**.

Starts **Flightdeck** + **PostgreSQL (`pgvector`)** first, then lets you enrol and join **AI Gateway**, **MCPRun**, **AgentRun**, and **Knowledge Hub** cleanly step-by-step using real Flightdeck enrolment tokens.

> **Note:** `dvara-local` is designed strictly for local development, prototyping, and evaluation — **not for production use**.

## 1. Start Flightdeck + PostgreSQL

```bash
curl -fsSL https://get.dvarahq.com/local | sh
```

Or download and inspect the tarball first:

```bash
curl -fsSLO https://github.com/dvarahq/dvara-local/releases/latest/download/dvara-local.tar.gz
tar -xzf dvara-local.tar.gz && cd dvara-local && ./dvara-local up
```

Then:
1. Open **Flightdeck** at `http://localhost:8090` and create your initial `owner` account.
2. Paste your `DVARA-` evaluation licence under **Settings › Licence** (request one at [docs.dvarahq.com/request-license](https://docs.dvarahq.com/request-license) — issued by email, usually the same business day).

## 2. Join an AI Gateway

1. In Flightdeck, open **Run › Runtimes** → **Add runtime** → choose **Gateway** → click **Register** and copy the one-time enrolment token.
2. Enrol and start the local AI Gateway:

```bash
./dvara-local join gateway <enrolment-token>
```

The AI Gateway (`mock/echo` enabled by default) joins Flightdeck and listens on `http://localhost:8080`.

## 3. Join MCPRun (with sample tool)

1. In Flightdeck, open **Run › Runtimes** → **Add runtime** → choose **MCPRun** → click **Register** and copy the token.
2. Enrol and start MCPRun:

```bash
./dvara-local join mcprun <enrolment-token>
```

Use `./examples/sample-mcp-tool.yaml` in **MCP Studio** to publish your first governed MCP tool.

## 4. Join AgentRun

1. In Flightdeck, open **Run › Runtimes** → **Add runtime** → choose **AgentRun** → click **Register** and copy the token and runtime ID.
2. Enrol and start AgentRun:

```bash
./dvara-local join agentrun <enrolment-token> <runtime-id>
```

## 5. Join Knowledge Hub

Knowledge Hub does not use an enrolment token — Flightdeck is pre-wired to `http://kb-ingest:8080` and `http://kb-query:8081` on the Compose network. Start Knowledge Hub and its local dependencies (`pgvector`, Kafka, Redis, SeaweedFS):

```bash
./dvara-local join knowledge
```

## Commands

```bash
./dvara-local up                                       # Start Flightdeck + PostgreSQL (pgvector)
./dvara-local join gateway <token>                     # Enrol and start AI Gateway (:8080)
./dvara-local join mcprun <token>                      # Enrol and start MCPRun (:8083)
./dvara-local join agentrun <token> [runtime-id]       # Enrol and start AgentRun (:8082)
./dvara-local join knowledge                           # Start Knowledge Hub (:8084 / :8085)
./dvara-local status                                   # Show container status
./dvara-local logs                                     # Tail logs
./dvara-local down                                     # Stop containers (keeps volumes)
./dvara-local reset                                    # Stop containers and wipe volumes
```

## Documentation

Full platform documentation: [docs.dvarahq.com](https://docs.dvarahq.com).
