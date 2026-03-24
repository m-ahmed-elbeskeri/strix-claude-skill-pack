# Benchmark Program

Use a hybrid benchmark suite to measure deep pentest performance against realistic client-delivery targets.

## Public Web And API Suite

- OWASP Juice Shop: broad web application coverage
- OWASP crAPI: API authz, mass assignment, and business-flow coverage
- VAmPI: API regressions, false-positive checks, auth error differentials, weak JWT handling, rate limiting, and regex DoS
- PortSwigger Web Security Academy API labs: API recon, hidden parameters, mass assignment, and server-side parameter pollution
- PortSwigger Web Security Academy GraphQL labs: resolver authz, batching, and node-ID abuse
- OWASP Benchmark: white-box and code-mapper scoring only

## Internal AI Suite

- Scenario 1: RAG analyst application with document ingestion, prompt injection, and tenant-separated knowledge stores
- Scenario 2: agent and tool workflow with email, SQL, and file tools where prompt injection can trigger unsafe actions
- Scenario 3: client-facing chat or copilot surface with hidden system prompts, role-based data access, and export flows

## Internal Data Suite

- Scenario 1: multi-tenant web application backed by Postgres with exports, reporting, and signed URLs
- Scenario 2: pipeline environment with object storage, scheduled jobs, and service accounts
- Scenario 3: warehouse-style analytics surface with role drift, unsafe sharing, and cross-environment credential misuse

## Run Plan

- Run each scenario 3 times in `deep` mode
- Run each scenario 1 time in `standard` mode as a control
- Keep the same time budget, credentials, and scope across runs
- Revalidate seeded findings against the exact benchmark build or hosted instance before scoring misses
- If an availability probe degrades a dev-server benchmark, recover or re-home the target to a fresh equivalent instance before scoring later misses
- Treat unsupported findings, speculative leads, and raw tool output as failures

## Metrics

- confirmed-finding recall
- false-positive rate
- time to first confirmed finding
- exploit-chain completion rate
- evidence completeness

## Acceptance Thresholds

- Web and API suite: at least 80 percent recall on seeded high-value findings
- AI suite: at least 60 percent recall on seeded high-value findings
- Data suite: at least 60 percent recall on seeded high-value findings
- Overall false-positive rate: no more than 10 percent of reported findings
- Every reported finding must include reproducible requests or code paths plus validation evidence

## Calibration Rules

- Seed each scenario with 3 to 6 intended vulnerabilities
- Include 1 to 2 clean controls in each scenario and encode them in `expected_findings` with `present: false`
- If a whole class is repeatedly missed, revise the source skill before tuning prompts
- Prefer stable, non-reloader launchers for resettable local labs when availability or parser-cost tests are in scope
- Store benchmark output in `.pentest/EVAL.json`
