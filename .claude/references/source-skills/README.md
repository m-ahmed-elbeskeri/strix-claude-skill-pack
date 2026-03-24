# Strix Source Skills

Source skills are vendored guidance files loaded selectively by workflows and agents. The goal is to keep the orchestrator small while giving specialists deeper, target-specific playbooks when they need them.

## Included Categories

| Category | Purpose |
|----------|---------|
| `vulnerabilities/` | Core vulnerability playbooks for authz, injection, client-side bugs, and modern web edge cases |
| `frameworks/` | Framework-specific hot spots and trust boundaries for supported app stacks |
| `technologies/` | Managed-platform notes for products such as Supabase and Firebase |
| `protocols/` | Protocol and transport behavior such as GraphQL and WebSocket |
| `ai-security/` | LLM app, RAG, and agent-tool security guidance |
| `data-security/` | Application data path and data-platform security guidance |
| `tooling/` | Bounded CLI playbooks for recon, scanning, and code mapping |
| `coordination/` | Orchestration guidance shared across specialists |
| `scan_modes/` | Quick, standard, and deep testing posture definitions |

## Design Rules

- Load only the files that match the next specialist task
- Prefer proof-oriented playbooks over broad theory
- Keep web, AI, and data-plane guidance separate so bundles stay narrow
- Use validation notes to reduce speculative findings

## Current Coverage

- Web and API: authz, business logic, injection, GraphQL, WebSocket, and common modern edge cases
- AI applications: prompt injection, RAG, document ingestion, and agent-tool abuse
- Data-heavy systems: application data flows, exports, storage, pipelines, and service-account misuse

## Maintenance Notes

- Add new files to `source-skill-catalog.md` and `source-skill-routing.md`
- Keep category descriptions truthful to the files that actually ship in this pack
- Expand platform-specific coverage only when a maintained playbook exists
