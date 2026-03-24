<purpose>
Handle CLI-style argument parsing and target normalization.
</purpose>

<core_principle>
Create a clean operator state before any security work starts.
</core_principle>

<required_reading>
Read:
- `@.claude/references/cli-reference.md`
- `@.claude/references/benchmark-scenario-manifest.md`
- `@.claude/references/source-skills/README.md`
</required_reading>

<process>
1. Parse repeatable targets.
2. Normalize or infer `--target-type`, preferring the most specific single type unless multiple planes clearly need first-class workstreams.
3. Normalize `--focus`.
4. Merge inline and file-based instructions.
5. Load the evaluation manifest if one is supplied.
6. Resolve config overrides.
7. Emit a normalized engagement summary for the orchestrator.
</process>
