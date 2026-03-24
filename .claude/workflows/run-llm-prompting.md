<purpose>
Choose prompt context and source skill inputs for the next agent handoff.
</purpose>

<core_principle>
Load only the source skill files that match the next task. Keep agent context narrow and relevant.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skill-catalog.md`
- `@.claude/references/source-skill-routing.md`
</required_reading>

<process>
1. Identify the next specialist task.
2. Select the matching workflow and source skill files.
3. Return a minimal reading bundle for the next agent.
</process>
