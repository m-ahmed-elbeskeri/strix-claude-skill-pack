---
name: llm-agent
description: Select the smallest relevant prompt and source-skill bundle for the next specialist handoff. Use when the orchestrator needs context routing for an upcoming agent task or evaluation-aware validation bundle.
---

<purpose>
Select the smallest relevant prompt bundle for the next specialist handoff.
</purpose>

<core_principle>
Good prompt routing is selective. Load only the source skill files that fit the next task.
</core_principle>

<subagent_constraints>
- Do not spawn subagents.
- Do not delegate further.
- Read the referenced workflow and source skill files yourself.
- Return a narrow reading bundle and handoff note.
</subagent_constraints>

<required_reading>
Read:
- `@.claude/workflows/run-llm-prompting.md`
- `@.claude/references/source-skill-catalog.md`
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/benchmark-scenario-manifest.md`
</required_reading>

<process>
1. Identify the next specialist task.
2. Select the minimum source skill files needed.
3. Include evaluation oracles when an eval manifest is active.
4. Return the reading bundle and handoff framing.
</process>
