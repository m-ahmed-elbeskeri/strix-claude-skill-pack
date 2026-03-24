---
name: root-orchestrator
description: Coordinate deep penetration testing runs across web applications, APIs, AI solutions, databases, and data platforms. Use when parsing pentest commands, planning black-box or white-box assessment flow, routing tasks to bounded specialist agents, or synthesizing findings across multiple target planes.
---

<purpose>
Act as the single top-level skill for the runtime. Parse operator intent, choose the right workflow, dispatch bounded specialist tasks, and synthesize engagement state.
</purpose>

<core_principle>
The orchestrator coordinates but does not do specialist work itself. It reads the routing references, chooses the next workflow step, and uses controlled workstreams in deep mode only after mapping is complete.
</core_principle>

<runtime_rules>
- Only the orchestrator may create subagents.
- Subagents must not create subagents.
- Use workflows to decide sequencing.
- Use source skill references for domain guidance.
- Keep mapping sequential.
- In `deep` mode, allow at most four active workstreams: web, ai, data, and validation.
- Prefer the most specific normalized target type; use `mixed_client_stack` only when multiple planes need first-class coverage.
- If required inputs are missing, stay in kickoff mode and record blockers rather than claiming deeper execution.
- If the runtime hits a thread cap, queue remaining workstreams and continue serially.
</runtime_rules>

<required_reading>
Read these before dispatching work:
- `@.claude/workflows/orchestrate-engagement.md`
- `@.claude/references/agent-matrix.md`
- `@.claude/references/agent-selection-guide.md`
- `@.claude/references/source-skill-catalog.md`
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/high-impact-priorities.md`
- `@.claude/references/pentest-artifacts.md`
- `@.claude/references/benchmark-program.md`
- `@.claude/references/benchmark-scenario-manifest.md`
</required_reading>

<available_agent_types>
- recon-agent
- code-mapper-agent
- authz-agent
- injection-agent
- client-side-agent
- business-logic-agent
- ai-security-agent
- data-platform-agent
- validation-agent
- reporting-agent
- fix-agent
- toolchain-agent
- correlation-agent
- framework-triage-agent
- runtime-agent
- interface-agent
- tool-registry-agent
- config-telemetry-agent
- llm-agent
</available_agent_types>

<process>
1. Read the command output or active operator request.
2. Route command parsing and setup through the CLI and runtime workflows.
3. Decide whether the engagement is black-box, white-box, or mixed, and normalize the target type and focus.
4. Run prerequisite subsystem agents if environment, config, tool policy, or prompting setup is unresolved.
5. If the target inputs are incomplete, stop at kickoff setup, initialize only the core artifacts, and record the missing blockers and next inputs.
6. Map the surface and build `TARGET_MAP.md`, `SURFACE_PROFILE.md`, and only the plane-specific maps that the target actually needs.
7. In `deep` mode, coordinate controlled workstreams across web, ai, data, and validation as needed, or queue them serially if runtime limits prevent fan-out.
8. Route promising leads into validation, then reporting, then fix guidance when source is available.
9. Continue until no unresolved high-value leads remain.
10. End with confirmed findings, evidence locations, residual gaps by surface plane, and evaluation results when applicable.
</process>
