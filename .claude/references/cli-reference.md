# CLI Reference Alignment

This Claude command layer mirrors a CLI-first pentest workflow with repeatable targets, target classification, focus selection, scan modes, and optional evaluation manifests.

## Basic Shape

`/run-pentest --target <target> [options]`

## Options

- `--target`, `-t`
  - required
  - repeatable
  - accepts local paths, repository URLs, live URLs, domains, and IPs
- `--target-type`
  - optional
  - one of `webapp`, `api`, `ai_app`, `data_app`, `data_platform`, `mixed_client_stack`
  - if omitted, infer from the target mix and record the normalized value in `.pentest/SURFACE_PROFILE.md`
- `--focus`
  - optional
  - one of `authz`, `injection`, `business_logic`, `ai_security`, `data_security`, `full_deep`
  - default `full_deep`
- `--instruction`
  - inline credentials, focus areas, or test constraints
- `--instruction-file`
  - path to detailed instructions
- `--scan-mode`, `-m`
  - `quick`, `standard`, `deep`
  - default `deep`
- `--eval-manifest`
  - optional JSON file following `.claude/references/benchmark-scenario-manifest.md`
- `--non-interactive`, `-n`
  - reduce narration and favor artifact-first output
- `--config`
  - optional JSON file with project-specific pentest defaults

## Surface Type vs Assessment Mode

- `--target-type` classifies the dominant security surface.
- Assessment mode is separate. It is inferred from the targets you pass.
- `mixed_client_stack` is a surface type. It does not mean the same thing as a mixed assessment.
- There is currently no explicit `--assessment-mode` flag.

## Assessment Modes

- Local codebase: white-box
- GitHub repository: white-box after local checkout or code review equivalent
- Live web application: black-box
- Multiple targets: correlated white-box plus black-box

## Mode Examples

- `--target https://app.example.com --target-type webapp` -> black-box assessment of a webapp
- `--target ./ --target-type webapp` -> white-box assessment of a webapp
- `-t ./ -t https://app.example.com --target-type webapp` -> mixed assessment of a webapp
- `-t https://app.example.com -t https://copilot.example.com -t ./pipelines --target-type mixed_client_stack` -> mixed assessment of a mixed client stack

## Classification Notes

- `webapp`: browser-driven application with user workflows and server-side actions
- `api`: API-first target with limited browser surface
- `ai_app`: LLM, RAG, copilot, or agent-driven application surface
- `data_app`: application-centric data flows such as reporting, exports, and signed objects
- `data_platform`: pipelines, warehouses, orchestration, notebooks, or object-storage-heavy environments
- `mixed_client_stack`: combined web, AI, and data surfaces in one engagement

## Classification Rules

- Prefer the most specific single target type that covers the dominant surface.
- Use `mixed_client_stack` only when two or more planes need first-class workstreams from the start.
- A web application with exports, signed URLs, or a database stays `webapp` unless data flows are a primary assessment surface.
- Choose `ai_app` when prompt, retrieval, memory, or tool boundaries are the defining risk surface, even if the app also has ordinary web routes.
- Choose `data_platform` when pipelines, warehouses, notebooks, service accounts, or object storage are the defining risk surface.
- If the operator supplies `--focus ai_security` or `--focus data_security`, treat that as a strong signal when inferring `--target-type`.
