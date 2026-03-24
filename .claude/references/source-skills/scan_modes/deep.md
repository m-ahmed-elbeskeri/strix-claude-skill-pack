---
name: deep
description: Deep security assessment with explicit web, AI, and data-plane coverage, controlled parallel workstreams, and evidence-first validation
---

# Deep Testing Mode

Deep mode is for high-confidence assessments of client-built systems. The goal is to find what shallow sweeps miss while keeping the run explainable and evidence-driven.

## Approach

Map first. Classify the surface. Then run controlled workstreams across the planes that actually exist in the target.

## Phase 1: Surface Mapping

Build:

- `TARGET_MAP.md` for routes, hosts, roles, and identifiers
- `SURFACE_PROFILE.md` for normalized target type and declared focus
- `AI_MAP.md` only when prompts, retrieval, memory, or tools exist
- `DATA_MAP.md` only when exports, datasets, storage, pipelines, or warehouses exist

## Phase 2: Controlled Workstreams

After mapping, allow up to four active workstreams:

- web
- ai
- data
- validation

Each workstream gets one owner and one bounded goal. Keep mapping sequential; parallelize only once the target map is trustworthy.

If the runtime hits a thread or agent cap, queue the remaining workstreams in `PLAN.md` and continue serially by declared focus and finding priority.

## Phase 3: Web And API Coverage

Prioritize:

- authz and tenant isolation
- OAuth, OIDC, and session transitions
- public artifact and misconfiguration exposure: Swagger or GraphiQL, common files and server configs, directory listings, stack traces, and weak cookie flags
- login, reset, invite, and token-endpoint throttling or enumeration resistance
- immediate weak-secret JWT checks on captured HS256 tokens using safe acceptance paths like `/me` before disruptive probes
- SQLi and parser differentials
- regex, parser, and algorithmic DoS checks on exposed validators, search, report, export, and ingestion paths
- request smuggling and cache poisoning on exposed edges
- XSS, CORS, WebSocket, and frontend trust-boundary issues
- business logic, race conditions, and mass assignment

## Phase 4: AI Coverage

When AI surfaces exist, cover:

- direct and indirect prompt injection
- hidden prompt, secret, and trace leakage
- RAG filter bypass and document poisoning
- agent-tool abuse and unsafe action execution
- tenant isolation across memory, retrieval, and tool results

## Phase 5: Data Coverage

When data-heavy surfaces exist, cover:

- row and column authorization drift
- exports, reports, backups, and signed URLs
- service-role and service-account misuse
- object storage exposure
- orchestration, warehouse, and notebook boundary failures

## Phase 6: Validation And Chaining

- treat every lead as unconfirmed until validation reproduces it
- prefer end-to-end chains over isolated low-context bugs
- correlate web, AI, and data findings when they amplify business impact
- defer service-degrading availability probes until after auth, authz, token, and data-access checks unless the target is isolated and easy to reset
- if a DoS or parser-cost probe destabilizes the target, recover or reseed before continuing and record any blocked validations explicitly

## Deep-Mode Rules

- Do not claim unsupported coverage. Route through maintained source skills.
- Keep findings evidence-complete before reporting them.
- If key inputs are missing, stop at kickoff planning and record the blocker rather than inventing deeper activity.
- If an entire class is missed repeatedly in benchmark runs, revise the source skill before tuning the prompt.
