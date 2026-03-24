<purpose>
Turn candidate leads into confirmed findings, operator-facing reports, and fix guidance.
</purpose>

<core_principle>
Validation comes before reporting, and reporting comes before remediation advice.
</core_principle>

<required_reading>
Read:
- `@.claude/references/evidence-template.md`
- `@.claude/references/pentest-artifacts.md`
- `@.claude/references/benchmark-program.md`
- `@.claude/references/source-skill-routing.md`
</required_reading>

<process>
1. Dispatch `validation-agent` against each candidate lead.
2. Route confirmed findings to `reporting-agent`.
3. Route fixable code issues to `fix-agent`.
4. Persist evidence, findings, fixes, and evaluation outputs in `.pentest/`.
</process>
