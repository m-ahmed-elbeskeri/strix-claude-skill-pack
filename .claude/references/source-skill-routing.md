# Source Skill Routing

Use this routing table when selecting the next workflow or agent bundle.

## Mapping

- `recon-agent`: `coordination/root_agent.md`, `tooling/subfinder.md`, `tooling/httpx.md`, `tooling/katana.md`, `tooling/naabu.md`, `tooling/nmap.md`, `protocols/websocket.md`
- `code-mapper-agent`: `coordination/root_agent.md`, `tooling/semgrep.md`, `frameworks/fastapi.md`, `frameworks/nestjs.md`, `frameworks/nextjs.md`, `protocols/graphql.md`, `protocols/websocket.md`, `technologies/firebase_firestore.md`, `technologies/supabase.md`, `ai-security/prompt_injection_and_model_trust.md`, `ai-security/rag_and_document_ingestion.md`, `ai-security/agent_tool_abuse.md`, `data-security/app_data_security.md`, `data-security/data_platform_security.md`

## Pentest Specialists

- `authz-agent`: `vulnerabilities/authentication_jwt.md`, `vulnerabilities/idor.md`, `vulnerabilities/broken_function_level_authorization.md`, `vulnerabilities/csrf.md`, `vulnerabilities/oauth_oidc_sso.md`, `data-security/app_data_security.md`
- `injection-agent`: `vulnerabilities/sql_injection.md`, `vulnerabilities/ssrf.md`, `vulnerabilities/xxe.md`, `vulnerabilities/rce.md`, `vulnerabilities/path_traversal_lfi_rfi.md`, `vulnerabilities/insecure_file_uploads.md`, `vulnerabilities/information_disclosure.md`, `vulnerabilities/subdomain_takeover.md`, `vulnerabilities/http_request_smuggling.md`, `vulnerabilities/server_side_parameter_pollution.md`, `vulnerabilities/web_cache_poisoning.md`, `vulnerabilities/availability_and_algorithmic_dos.md`
- `client-side-agent`: `vulnerabilities/xss.md`, `vulnerabilities/csrf.md`, `vulnerabilities/open_redirect.md`, `vulnerabilities/cors.md`, `vulnerabilities/prototype_pollution.md`, `protocols/websocket.md`, `frameworks/nextjs.md`
- `business-logic-agent`: `vulnerabilities/business_logic.md`, `vulnerabilities/race_conditions.md`, `vulnerabilities/mass_assignment.md`, `vulnerabilities/availability_and_algorithmic_dos.md`, `data-security/app_data_security.md`
- `ai-security-agent`: `ai-security/prompt_injection_and_model_trust.md`, `ai-security/rag_and_document_ingestion.md`, `ai-security/agent_tool_abuse.md`, `data-security/app_data_security.md`
- `data-platform-agent`: `data-security/app_data_security.md`, `data-security/data_platform_security.md`, `protocols/graphql.md`, `technologies/firebase_firestore.md`, `technologies/supabase.md`
- `framework-triage-agent`: `frameworks/fastapi.md`, `frameworks/nestjs.md`, `frameworks/nextjs.md`, `protocols/graphql.md`, `protocols/websocket.md`, `technologies/firebase_firestore.md`, `technologies/supabase.md`, `ai-security/prompt_injection_and_model_trust.md`, `data-security/data_platform_security.md`
- `toolchain-agent`: all files under `tooling/`

## Validation And Synthesis

- `validation-agent`: the source files used by the lead-producing agent, plus `coordination/root_agent.md`
- `reporting-agent`: the source files used to confirm the finding, plus `.claude/references/evidence-template.md`
- `fix-agent`: the source files relevant to the confirmed finding and the affected framework, protocol, or technology docs
- `correlation-agent`: any source files involved in the chain being correlated

## Runtime Subsystems

- `runtime-agent`: `.claude/references/product-surface-map.md`
- `interface-agent`: `.claude/references/pentest-artifacts.md`, `.claude/references/benchmark-program.md`
- `tool-registry-agent`: all files under `tooling/` as needed
- `config-telemetry-agent`: `.claude/references/cli-reference.md`, `.claude/references/pentest-artifacts.md`, `.claude/references/benchmark-scenario-manifest.md`
- `llm-agent`: `.claude/references/source-skill-catalog.md`, `.claude/references/source-skill-routing.md`, `.claude/references/benchmark-scenario-manifest.md`
