<purpose>
Resolve config inputs and keep engagement artifacts synchronized.
</purpose>

<core_principle>
Configuration and state tracking should be handled centrally so specialist agents do not duplicate bookkeeping.
</core_principle>

<required_reading>
Read:
- `@.claude/references/pentest-artifacts.md`
- `@.claude/references/cli-reference.md`
- `@.claude/references/benchmark-scenario-manifest.md`
</required_reading>

<process>
1. Resolve config overrides and defaults.
2. Load and normalize the evaluation manifest when present.
3. Initialize or update `.pentest/` artifacts, including `SURFACE_PROFILE.md`, `AI_MAP.md`, `DATA_MAP.md`, and `EVAL.json` when needed.
4. Return the current engagement state to the orchestrator.
</process>
