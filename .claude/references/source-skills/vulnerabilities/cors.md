---
name: cors
description: CORS security testing covering origin reflection, credentialed cross-origin access, regex mistakes, null origin handling, and cache interactions
---

# CORS

Security testing for cross-origin resource sharing. Focus on origin validation, credential handling, and cache behavior around cross-origin responses.

## Key Vulnerabilities

- wildcard origins combined with credentials
- reflected `Origin` without strict allowlisting
- permissive regex patterns or suffix matching
- trusting `null` origin or malformed origins
- preflight responses that are stricter than actual responses
- missing `Vary: Origin` causing cache confusion

## Testing Methodology

1. Enumerate all credentialed APIs, admin panels, and export endpoints
2. Test exact, suffix, subdomain, scheme, and `null` origin variants
3. Compare preflight and actual response behavior
4. Confirm whether cookies, bearer tokens, or exposed headers make the issue exploitable

## Validation Requirements

- include the attacking origin and the server response headers
- show that sensitive data or actions are reachable cross-origin
- document whether the issue is read, write, or cache-amplified
