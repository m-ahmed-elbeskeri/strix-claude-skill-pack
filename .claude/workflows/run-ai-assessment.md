<purpose>
Drive an AI application assessment after the AI surface is mapped.
</purpose>

<core_principle>
Test prompt, retrieval, memory, and tool boundaries explicitly. Do not treat AI features as ordinary web inputs.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/source-skills/ai-security/prompt_injection_and_model_trust.md`
- `@.claude/references/source-skills/ai-security/rag_and_document_ingestion.md`
- `@.claude/references/source-skills/ai-security/agent_tool_abuse.md`
- `@.claude/references/source-skills/vulnerabilities/oauth_oidc_sso.md`
- `@.claude/references/source-skills/data-security/app_data_security.md`
</required_reading>

<process>
1. Review `AI_MAP.md`, active principals, and the current focus.
2. Choose the next AI boundary: prompt, retrieval, memory, tool, or export.
3. Dispatch `ai-security-agent` with one target slice and one testing objective.
4. Route authz or data follow-ups to `authz-agent` or `data-platform-agent` when the issue crosses those boundaries.
5. Send promising evidence to validation before moving on.
</process>
