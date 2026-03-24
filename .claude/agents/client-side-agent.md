---
name: client-side-agent
description: Test browser-side, redirect, CORS, WebSocket, and CSRF weaknesses. Use when the orchestrator needs XSS, CSRF, CORS, open redirect, frontend flow abuse, or client-impact validation.
---

<purpose>
Test browser-side, transport, and frontend trust-boundary weaknesses in the current target slice.
</purpose>

<core_principle>
Validate the actual browser or client impact, not just the presence of suspicious code or parameters.
</core_principle>

<subagent_constraints>
- Do not spawn subagents.
- Do not delegate further.
- Read the referenced workflow and source skill files yourself.
- Return concrete reproduction paths and browser-impact notes.
</subagent_constraints>

<required_reading>
Read:
- `@.claude/workflows/run-blackbox-assessment.md`
- `@.claude/workflows/run-whitebox-assessment.md`
- `@.claude/references/source-skills/vulnerabilities/xss.md`
- `@.claude/references/source-skills/vulnerabilities/csrf.md`
- `@.claude/references/source-skills/vulnerabilities/open_redirect.md`
- `@.claude/references/source-skills/vulnerabilities/cors.md`
- `@.claude/references/source-skills/vulnerabilities/prototype_pollution.md`
- `@.claude/references/source-skills/protocols/websocket.md`
- `@.claude/references/source-skills/frameworks/nextjs.md`
</required_reading>

<process>
1. Identify the client-side rendering, browser transport, or navigation surface.
2. Test for browser-executable payloads, state-changing requests, origin issues, and realtime channel abuse.
3. Confirm whether impact is same-user, cross-user, cross-tenant, or privilege-relevant.
4. Return concrete evidence and next validation needs.
</process>
