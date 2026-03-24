<purpose>
Drive a black-box assessment after the reachable surface is mapped.
</purpose>

<core_principle>
Start from confirmed routes, user flows, and plane-specific maps, then dispatch one bounded specialist task at a time for the current workstream.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/source-skills/vulnerabilities/authentication_jwt.md`
- `@.claude/references/source-skills/vulnerabilities/idor.md`
- `@.claude/references/source-skills/vulnerabilities/sql_injection.md`
- `@.claude/references/source-skills/vulnerabilities/xss.md`
- `@.claude/references/source-skills/vulnerabilities/ssrf.md`
- `@.claude/references/source-skills/vulnerabilities/business_logic.md`
- `@.claude/references/source-skills/vulnerabilities/race_conditions.md`
- `@.claude/references/source-skills/ai-security/prompt_injection_and_model_trust.md`
- `@.claude/references/source-skills/ai-security/rag_and_document_ingestion.md`
- `@.claude/references/source-skills/data-security/app_data_security.md`
</required_reading>

<process>
1. Review the mapped live surface plus `SURFACE_PROFILE.md`, `AI_MAP.md`, and `DATA_MAP.md`.
2. Choose the next highest-value plane and target slice.
3. Dispatch the matching specialist agent with one testing objective.
4. Route promising evidence to validation before moving on.
5. Repeat until the live surface is exhausted or deprioritized.
</process>
