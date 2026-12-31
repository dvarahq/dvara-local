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
1. Open **Flightdeck** at `http://localhost:8090` and create your initial `owner` account. The page asks for the setup code that `up` showed at the end (also in `.env`, as `DVARA_FLIGHTDECK_SETUP_CODE`).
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

MCPRun is ready to use once you promote a tool server to it; until then Flightdeck may show it as unavailable. Its image is
built for Intel and AMD processors only, so Docker Desktop emulates it on an Apple silicon Mac.

Use `./examples/sample-mcp-tool.yaml` in **MCP Studio** to publish your first governed MCP tool.

## 4. Join AgentRun

1. In Flightdeck, open **Run › Runtimes** → **Add runtime** → choose **AgentRun** → click **Register** and copy the token and runtime ID.
2. Enrol and start AgentRun:

```bash
./dvara-local join agentrun <enrolment-token> <runtime-id>
```

## 5. Join Knowledge Hub

Before you start, paste your licence in Flightdeck and create a workspace with at least one environment. Then:

```bash
./dvara-local join knowledge [workspace name or id]     # without a name: your first workspace
```

This starts Knowledge Hub (one app, `kb`), the services it needs (Kafka, Redis, SeaweedFS) and Keycloak. Vectors
are kept in the PostgreSQL that is already running (`pgvector`). Flightdeck restarts once.

**Signing in.** The Knowledge pages need a sign-in from an identity provider, so this step also turns on single sign-on
through Keycloak:

1. Sign out of Flightdeck, open `http://localhost:8090/login` and choose single sign-on.
2. Sign in as one of these two people, with the password that the command prints (it's also in `.env`):

| Person | Role | What they see |
|---|---|---|
| `knowledge@dvara.local` | Admin of the workspaces in the joined workspace's team | A workspace's knowledge bases and documents, one workspace at a time: add, search, share and delete |
| `organization@dvara.local` | Admin of the organization | **Organization › Knowledge settings**: every workspace's use, sources and limits together |

- **The owner still signs in with their password.** Other people who have only a password can't sign in while single
  sign-on is on. To let them, set `DVARA_FLIGHTDECK_SECURITY_BREAKGLASSEMAILS` for `dvara-flightdeck`.
- **Use Chrome, Edge or Firefox.** Safari may refuse Keycloak's cookies on `http://`.
- **Uploads and searches need no model key.** For written answers, set `OPENAI_API_KEY` in `.env` and join again.
- **Joining takes a few minutes** the first time: Knowledge Hub downloads its embedding model, and is ready once it has.
- **Port 8180 must be free**, or set `KEYCLOAK_PORT` in `.env`. Every other port can be changed there too.
- **Memory:** allow about 3 GB more for Docker.

## Upgrading from 1.47

Knowledge Hub 1.48.0 needs a new, empty database, so a copy with 1.47 data has to start again. **This erases everything in
it:** Flightdeck's accounts and workspaces, the runtimes that joined, and all documents.

```bash
./dvara-local reset                     # erases the local data
```

Then set `DVARA_VERSION=1.48.0` in `.env`, run `./dvara-local up`, and join again from step 1. Knowledge Hub now has one
port, `KB_PORT`, in place of `KB_INGEST_PORT` and `KB_QUERY_PORT`.

## Commands

```bash
./dvara-local up                                       # Start Flightdeck + PostgreSQL (pgvector)
./dvara-local join gateway <token>                     # Enrol and start AI Gateway (:8080)
./dvara-local join mcprun <token>                      # Enrol and start MCPRun (:8083)
./dvara-local join agentrun <token> [runtime-id]       # Enrol and start AgentRun (:8082)
./dvara-local join knowledge [workspace]               # Start Knowledge Hub (:8084) and Keycloak (:8180)
./dvara-local status                                   # Show container status
./dvara-local logs                                     # Tail logs
./dvara-local down                                     # Stop containers (keeps volumes)
./dvara-local reset                                    # Stop containers and wipe volumes
```

## Documentation

Full platform documentation: [docs.dvarahq.com](https://docs.dvarahq.com).
