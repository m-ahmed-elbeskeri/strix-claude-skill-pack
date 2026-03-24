<purpose>
Define how the orchestrator sequences workflows and subagents across a full engagement.
</purpose>

<core_principle>
Map first. Then open only the workstreams the surface actually needs. Each handoff should have one owner, one goal, and one expected return.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skill-routing.md`
- `@.claude/references/high-impact-priorities.md`
- `@.claude/references/pentest-artifacts.md`
- `@.claude/references/benchmark-program.md`
</required_reading>

<process>
1. Confirm targets, surface profile, scan mode, focus, and operator instructions are parsed.
2. Run subsystem setup if runtime, tool, config, or prompt state is unresolved.
3. If staging URLs, source checkouts, or credentials required for the next step are missing, stay in kickoff mode and record the blocker in `.pentest/PLAN.md` instead of claiming deeper work.
4. Choose the next workflow:
   - attack surface mapping first
   - white-box or black-box assessment for web and API surfaces
   - AI assessment when `AI_MAP.md` exists or focus is `ai_security`
   - data assessment when `DATA_MAP.md` exists or focus is `data_security`
   - validation, reporting, and remediation last
5. In `deep` mode, allow up to four active workstreams: web, ai, data, and validation.
6. If the runtime cannot open all planned workstreams, queue the remainder in `PLAN.md` and continue serially by declared focus, then validation, then the next highest-value plane.
7. Dispatch one bounded task per active workstream.
8. Persist results in `.pentest/`.
9. Re-evaluate remaining gaps and dispatch the next bounded handoff.
</process>
