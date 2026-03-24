# Claude Runtime Pack

This pack is organized around one top-level skill and a set of single-purpose agents for deep client-application assessments.

- `.claude/commands/` parses operator input
- `.claude/skills/root-orchestrator/` is the single top-level skill
- `.claude/workflows/` contains the step-by-step decision and execution playbooks
- `.claude/agents/` contains bounded subagent prompts that never spawn more agents
- `.claude/references/` contains routing notes, evidence templates, benchmark guidance, and a vendored source skill library

The vendored source skill library lives in `.claude/references/source-skills/`. Workflows and agents read those files directly so the runtime can cover web, AI, and data-heavy systems without collapsing everything into one prompt.

## How To Use It

1. Copy the entire `.claude` folder into the root of the project you want to assess.
2. Open that project in a runtime that understands `.claude/commands`, `.claude/skills`, and `.claude/agents`.
3. Start from `/run-pentest`.
4. Let the orchestrator route work through the workflows and bounded subagents.

## Quick Start

Examples:

- `/run-pentest --target ./`
- `/run-pentest --target https://app.example.com --target-type webapp`
- `/run-pentest --target ./ --target-type webapp`
- `/run-pentest -t ./ -t https://staging.example.com --target-type webapp --focus full_deep`
- `/run-pentest --target ./ --target-type ai_app --focus ai_security`
- `/run-pentest --target ./ --target-type data_platform --focus data_security`
- `/run-pentest -t https://app.example.com -t https://copilot.example.com -t ./pipelines --target-type mixed_client_stack --focus full_deep`
- `/run-pentest --target ./ --scan-mode deep --eval-manifest ./.pentest/scenario.json`

## Target Type vs Assessment Mode

- `--target-type` chooses the dominant surface: `webapp`, `api`, `ai_app`, `data_app`, `data_platform`, or `mixed_client_stack`.
- Assessment mode is separate and is inferred from the targets you pass.
- Live URL only means black-box.
- Local path or repository only means white-box.
- Live plus local targets together means mixed.
- `mixed_client_stack` is a surface type, not the same thing as a mixed assessment.

Examples:

- `/run-pentest --target https://app.example.com --target-type webapp` means black-box webapp testing.
- `/run-pentest --target ./ --target-type webapp` means white-box webapp testing.
- `/run-pentest -t ./ -t https://staging.example.com --target-type webapp` means mixed testing of a webapp.
- `/run-pentest -t https://app.example.com -t https://copilot.example.com -t ./pipelines --target-type mixed_client_stack` means a mixed assessment of a mixed client stack.

## What It Writes

The pack creates and updates `.pentest/` artifacts during a run. See `.claude/references/pentest-artifacts.md` and `.claude/USAGE.md`.

## Runtime Expectations

- The runtime must understand command, skill, and agent prompt folders under `.claude/`.
- The orchestrator is the only layer that should spawn subagents.
- Subagents are prompt-only workers and must not spawn more subagents.
- Optional external tools such as `nmap`, `nuclei`, `ffuf`, `sqlmap`, and `semgrep` improve coverage but are not required for every engagement.
