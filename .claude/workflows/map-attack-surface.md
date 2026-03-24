<purpose>
Map reachable assets, routes, code entry points, prompts, retrieval paths, and high-value pivots before deeper testing.
</purpose>

<core_principle>
Map first, exploit second. Good coverage comes from explicit target maps, surface profiles, and plane-specific maps, not guesswork.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skills/coordination/root_agent.md`
- `@.claude/references/source-skills/tooling/subfinder.md`
- `@.claude/references/source-skills/tooling/httpx.md`
- `@.claude/references/source-skills/tooling/katana.md`
- `@.claude/references/source-skills/tooling/naabu.md`
- `@.claude/references/source-skills/tooling/nmap.md`
- `@.claude/references/source-skills/tooling/semgrep.md`
- `@.claude/references/source-skills/protocols/websocket.md`
- `@.claude/references/source-skills/ai-security/prompt_injection_and_model_trust.md`
- `@.claude/references/source-skills/ai-security/rag_and_document_ingestion.md`
- `@.claude/references/source-skills/data-security/app_data_security.md`
- `@.claude/references/source-skills/data-security/data_platform_security.md`
</required_reading>

<process>
1. Decide whether the next mapper is external, code-focused, or mixed.
2. Dispatch `recon-agent` for live routes, realtime endpoints, uploads, exports, and externally reachable services.
3. Dispatch `code-mapper-agent` for handlers, prompts, retrieval, tools, jobs, exports, and privileged data paths.
4. Route framework or platform uncertainty to `framework-triage-agent`.
5. Persist `TARGET_MAP.md`, `SURFACE_PROFILE.md`, `AI_MAP.md`, `DATA_MAP.md`, and uncovered leads.
</process>
