<purpose>
Drive an application-data or data-platform assessment after the data surface is mapped.
</purpose>

<core_principle>
Model the data boundary first, then test row, tenant, export, storage, and job controls at the layer that actually enforces them.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/source-skills/data-security/app_data_security.md`
- `@.claude/references/source-skills/data-security/data_platform_security.md`
- `@.claude/references/source-skills/protocols/graphql.md`
- `@.claude/references/source-skills/technologies/firebase_firestore.md`
- `@.claude/references/source-skills/technologies/supabase.md`
- `@.claude/references/source-skills/vulnerabilities/sql_injection.md`
</required_reading>

<process>
1. Review `DATA_MAP.md`, active principals, and the current focus.
2. Choose the next data boundary: API or GraphQL path, export, signed object, storage layer, pipeline, warehouse, or notebook.
3. Dispatch `data-platform-agent` with one target slice and one testing objective.
4. Route authz or injection follow-ups to `authz-agent` or `injection-agent` when the issue crosses those boundaries.
5. Send promising evidence to validation before moving on.
</process>
