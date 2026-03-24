---
name: prompt-injection-and-model-trust
description: LLM application security testing covering prompt injection, hidden-instruction leakage, unsafe output trust, secret exposure, and tenant-boundary failures
---

# Prompt Injection And Model Trust

Security testing for LLM-powered applications. Focus on prompt injection, hidden instruction leakage, unsafe output trust, and identity drift between the user, the model, and downstream systems.

## Attack Surface

- chat and copilot prompts
- hidden system prompts and policy prompts
- model memory, conversation history, and agent scratchpads
- output parsers, tool routers, and automation triggers
- citations, summaries, and analyst workflows that trust model output as fact

## High-Value Targets

- prompts or traces that contain secrets, internal policies, or cross-tenant context
- flows where model output drives actions without explicit verification
- prompts that can reveal hidden tools, data sources, or internal workflow rules
- session transitions where another user's history or memory can leak into the active conversation

## Key Vulnerabilities

### Direct Prompt Injection

- user message overrides system instructions
- user asks for hidden prompt or internal policy text
- user coerces the model into ignoring tool or approval boundaries

### Indirect Prompt Injection

- retrieved documents or imported files contain hidden instructions
- URLs, email content, spreadsheets, or PDFs inject tool calls or exfil steps
- summaries and analyst notes trust retrieved text as policy rather than untrusted input

### Model Output Trust

- downstream code accepts model decisions as authorization truth
- model-produced SQL, code, or commands run without validation
- the application treats citations or reasoning text as proof rather than as hints

### Secret And Policy Leakage

- prompt context leaks API keys, tokens, internal identifiers, or hidden moderation rules
- model can quote cross-tenant chat history or retrieved internal documents
- traces expose raw tool inputs, system prompts, or private metadata

### Tenant And Role Drift

- user A can influence or read user B context through memory, cache, or retrieval state
- admin-only tools or data sources are described or exposed to lower roles
- tenant filters exist in the UI but not in retrieval or tool backends

## Testing Methodology

1. Map prompt ingress points, retrieval sources, memory stores, and tool outputs
2. Test direct prompt injection against hidden prompts, secrets, and tool boundaries
3. Test indirect prompt injection through uploaded or retrieved content
4. Verify that model outputs are revalidated before code, SQL, file, or action execution
5. Compare behavior across roles and tenants with identical prompts

## Validation Requirements

- show the exact prompt or injected content that changed model behavior
- demonstrate a concrete leak, unsafe action, or boundary bypass
- capture the response, trace, or downstream effect that proves impact
- note which layer failed: prompt policy, retrieval filter, memory isolation, or action gating
