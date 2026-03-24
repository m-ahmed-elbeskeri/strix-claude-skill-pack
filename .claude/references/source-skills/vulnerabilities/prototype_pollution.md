---
name: prototype-pollution
description: JavaScript prototype pollution testing covering unsafe merges, path setters, server-side gadgets, and browser-impact chains
---

# Prototype Pollution

Security testing for JavaScript applications that merge, clone, or set object paths from untrusted input. Focus on pollution sources, gadgets, and privilege-relevant impact.

## Attack Surface

- deep merge helpers and object cloning
- query-string and JSON body parsers
- config objects passed into authorization, fetch, or template code
- browser state and server-side Node.js code paths

## Key Vulnerabilities

- `__proto__`, `constructor.prototype`, or path-based pollution
- polluted defaults affecting authz, fetch options, or template rendering
- client-side gadgets that lead to XSS, redirect, or state manipulation
- server-side gadgets that affect file paths, command options, or request behavior

## Testing Methodology

1. Identify merge, clone, and path-setter utilities
2. Test pollution sources across query, JSON, multipart, and websocket inputs
3. Trace whether polluted properties change privilege, routing, or execution behavior
4. Prefer impact chains that demonstrate authz, XSS, SSRF, or server-side control

## Validation Requirements

- show the source payload and the polluted property
- demonstrate a real gadget or behavior change
- capture whether the impact is client-side, server-side, or both
