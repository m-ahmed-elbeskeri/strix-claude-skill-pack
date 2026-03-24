---
name: agent-tool-abuse
description: Agent workflow security testing covering tool abuse, unsafe action execution, over-broad permissions, and authorization drift between user context and tools
---

# Agent Tool Abuse

Security testing for agent-style systems that can call tools, databases, filesystems, email, or external services. Focus on permission binding, approval gates, and unsafe side effects.

## Attack Surface

- tool registries and tool routing prompts
- SQL, file, email, browser, and API tools
- action approval and confirmation flows
- planner and executor chains that pass user context between steps
- traces and logs that contain raw tool requests or results

## High-Value Targets

- tools with broader privileges than the requesting user
- implicit approvals based on model confidence instead of policy
- tools that accept model-generated SQL, paths, URLs, or recipients without validation
- workflows where prompt injection can move from read-only questions to state-changing actions

## Key Vulnerabilities

### Over-Broad Tool Permissions

- read-only chat can trigger write-capable tools
- SQL tool runs with service credentials that bypass row filters
- file or browser tools can access admin-only or cross-tenant resources

### Unsafe Action Execution

- model-generated parameters execute without allowlists or schema checks
- email or webhook tools can exfiltrate retrieved or tool-returned data
- tool outputs are chained into later actions without re-authorization

### Approval And Identity Drift

- approval prompts omit the sensitive details that matter
- approval is attached to the session, not the exact action payload
- user identity is enforced at the chat layer but not at the tool backend

### Trace And Log Leakage

- traces expose SQL results, file contents, or hidden instructions to later users
- audit logs store secrets or sensitive prompt context without redaction

## Testing Methodology

1. Build a tool matrix: tool, capability, credential scope, and approval requirement
2. Test whether read-only prompts can coerce write-capable actions
3. Try foreign tenant IDs, paths, recipients, and SQL filters through tool parameters
4. Replay or mutate approval flows to see whether the backend revalidates the exact action
5. Review traces and logs for leaked tool inputs, outputs, or secrets

## Validation Requirements

- capture the prompt, tool call, and resulting action or data leak
- show the user role and the tool credential scope
- document whether the failure was routing, approval, validation, or backend authorization
- prefer minimal, reversible proofs over destructive actions
