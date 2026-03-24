# Using This Pack

## Install

Copy the entire [`.claude`](C:/Users/A/Downloads/strix-main2/.claude) folder into the root of the target project.

Expected layout:

```text
your-project/
  .claude/
  app/
  src/
  ...
```

## What The Runtime Needs

This pack is designed for runtimes that:

- read `.claude/commands/`
- read `.claude/skills/`
- read `.claude/agents/`
- allow the top-level prompt to route work through referenced workflow files

The pack is self-contained. It does not need the external `strix-main2` source tree at runtime because the source skill library is already vendored into `.claude/references/source-skills/`.

## Entry Point

Start with:

```text
/run-pentest --target <target> [options]
```

Common examples:

```text
/run-pentest --target ./
/run-pentest --target https://app.example.com --target-type webapp
/run-pentest --target ./ --target-type webapp
/run-pentest -t ./ -t https://staging.example.com --target-type webapp --focus full_deep
/run-pentest --target ./ --target-type ai_app --focus ai_security
/run-pentest --target ./ --target-type data_platform --focus data_security
/run-pentest -t https://app.example.com -t https://copilot.example.com -t ./pipelines --target-type mixed_client_stack --focus full_deep
/run-pentest --target ./ --scan-mode deep --eval-manifest ./.pentest/scenario.json
```

## Supported Options

- `--target`, `-t`: repeatable target input
- `--target-type`: `webapp`, `api`, `ai_app`, `data_app`, `data_platform`, or `mixed_client_stack`
- `--focus`: `authz`, `injection`, `business_logic`, `ai_security`, `data_security`, or `full_deep`
- `--instruction`: inline operator instructions
- `--instruction-file`: load instructions from a file
- `--scan-mode`, `-m`: `quick`, `standard`, or `deep`
- `--eval-manifest`: benchmark scenario manifest for repeated evaluation runs
- `--non-interactive`, `-n`: reduce narration and favor artifact-first output
- `--config`: optional JSON config file

## Target Type vs Assessment Mode

- `--target-type` chooses the dominant surface and routing shape.
- Assessment mode is inferred from `--target` inputs.
- Live URL only means black-box.
- Local path or repository only means white-box.
- Live plus local targets together means mixed.
- `mixed_client_stack` is a surface classification, not a synonym for mixed assessment mode.

Examples:

- `/run-pentest --target https://app.example.com --target-type webapp` -> black-box webapp
- `/run-pentest --target ./ --target-type webapp` -> white-box webapp
- `/run-pentest -t ./ -t https://staging.example.com --target-type webapp` -> mixed webapp
- `/run-pentest -t https://app.example.com -t https://copilot.example.com -t ./pipelines --target-type mixed_client_stack` -> mixed assessment of a mixed client stack

## How It Works

1. The command in [run-pentest.md](C:/Users/A/Downloads/strix-main2/.claude/commands/run-pentest.md) parses the operator input.
2. The main skill in [SKILL.md](C:/Users/A/Downloads/strix-main2/.claude/skills/root-orchestrator/SKILL.md) decides the next workflow.
3. The orchestrator reads the workflow files under [workflows](C:/Users/A/Downloads/strix-main2/.claude/workflows).
4. The orchestrator dispatches bounded tasks to subagents in [agents](C:/Users/A/Downloads/strix-main2/.claude/agents).
5. The subagents read only the relevant source guidance from [source-skills](C:/Users/A/Downloads/strix-main2/.claude/references/source-skills).
6. The orchestrator records results and chooses the next step.

## What Gets Written

The pack expects to create `.pentest/` in the project root.

Typical outputs:

- `.pentest/TARGETS.md`
- `.pentest/PLAN.md`
- `.pentest/TARGET_MAP.md`
- `.pentest/SURFACE_PROFILE.md`
- `.pentest/AI_MAP.md`
- `.pentest/DATA_MAP.md`
- `.pentest/LEADS.md`
- `.pentest/EVIDENCE/`
- `.pentest/FINDINGS/`
- `.pentest/REPORT.md`
- `.pentest/FIXES.md`
- `.pentest/EVAL.json`

## Optional Tooling

Some workflows become more useful when these tools are installed and available:

- `nmap`
- `naabu`
- `subfinder`
- `httpx`
- `katana`
- `ffuf`
- `nuclei`
- `sqlmap`
- `semgrep`

The pack can still operate without all of them, but tool-assisted recon and validation will be narrower.

## Handoff Notes

- Copying `.claude` into another project is enough to move the pack.
- The pack's testing guidance is local to the copied folder.
- If you update the source skill library in one project, those changes do not automatically propagate to other copied packs unless you sync them manually.
