# Squadplay

Community app for amateur football: teams, friendly matches, competitions, chat and ratings.

| Part | Stack |
| --- | --- |
| `backend/` | Go 1.27 modular monolith, PostgreSQL |
| `mobile/` | Flutter 3.47, Riverpod 3, go_router |
| `api/` | OpenAPI 3.1 contract |

Shared services (Postgres, Traefik, Zitadel, …) come from the separate `infra` repository.

## Development

Everything runs in Dev Containers (WSL 2 + Docker + VS Code):

1. Open the repository root in VS Code.
2. **Dev Containers: Reopen in Container** → `squadplay-backend` or `squadplay-mobile`.
