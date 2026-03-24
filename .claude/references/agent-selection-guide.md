# Agent Selection Guide

Use this guide when choosing the next bounded subagent task.

## Mapping First

- Choose `recon-agent` when the next uncertainty is outside the codebase: URLs, routes, hosts, parameters, realtime endpoints, or reachable features.
- Choose `code-mapper-agent` when the next uncertainty is inside the codebase: handlers, sinks, retrieval paths, jobs, data exports, or privileged logic.

## Specialist Testing

- Choose `authz-agent` for login state, role checks, object ownership, tenant boundaries, OAuth or OIDC flows, session transitions, and JWT handling.
- Choose `injection-agent` for server-side parser or sink control: SQL, XML, filesystems, SSRF, command execution, uploads, traversal, request smuggling, and parser differentials.
- Choose `client-side-agent` for browser execution, CSRF state changes, CORS, WebSocket browser flows, redirect handling, and frontend trust-boundary issues.
- Choose `business-logic-agent` for sequencing, replay, race windows, hidden-field control, and broken workflow invariants.
- Choose `ai-security-agent` for prompt injection, retrieval leakage, document poisoning, unsafe tool use, and model-output trust failures.
- Choose `data-platform-agent` for app-data access drift, exports, signed URLs, service-account abuse, object storage, pipelines, orchestration, and warehouse boundaries.
- Choose `framework-triage-agent` when the core question is how the framework, protocol, AI runtime, or managed platform behaves, not whether a vulnerability is already proven.

## Validation And Synthesis

- Choose `validation-agent` when a lead exists but still needs proof, reproducibility, or tighter scoping.
- Choose `reporting-agent` only after a finding is confirmed.
- Choose `fix-agent` only after the failure boundary is understood well enough to propose a safe remediation.
- Choose `correlation-agent` when two or more separate observations may form a larger attack path.

## Runtime And Support

- Choose `toolchain-agent` when a bounded supporting tool run is the next best action.
- Choose `runtime-agent` when environment limits or assumptions may affect every later step.
- Choose `tool-registry-agent` when a tool choice or execution boundary is still unclear.
- Choose `config-telemetry-agent` when `.pentest/` state, evaluation manifests, or config inputs are stale or missing.
- Choose `interface-agent` when the next need is a concise operator update rather than new testing.
- Choose `llm-agent` when the next subagent handoff needs a smaller, more relevant reading bundle.
