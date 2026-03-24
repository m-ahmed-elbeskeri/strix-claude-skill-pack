<purpose>
Select and run supporting tools with bounded scope and predictable output.
</purpose>

<core_principle>
Tools support reasoning. They do not replace it. Always run the smallest useful command that answers the next question.
</core_principle>

<required_reading>
Read:
- `@.claude/references/source-skills/tooling/ffuf.md`
- `@.claude/references/source-skills/tooling/httpx.md`
- `@.claude/references/source-skills/tooling/katana.md`
- `@.claude/references/source-skills/tooling/naabu.md`
- `@.claude/references/source-skills/tooling/nmap.md`
- `@.claude/references/source-skills/tooling/nuclei.md`
- `@.claude/references/source-skills/tooling/semgrep.md`
- `@.claude/references/source-skills/tooling/sqlmap.md`
- `@.claude/references/source-skills/tooling/subfinder.md`
</required_reading>

<process>
1. Define the question the tool run must answer.
2. Choose the narrowest tool and flags that answer it.
3. Run the tool once with explicit outputs.
4. Summarize the result for the orchestrator.
5. Hand any exploit leads to the relevant specialist agent.
</process>
