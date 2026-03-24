---
name: server-side-parameter-pollution
description: Server-side parameter pollution testing covering duplicate key handling, upstream and downstream parser drift, and hidden parameter override paths
---

# Server-Side Parameter Pollution

Security testing for parser and routing differentials caused by duplicate, conflicting, or hidden parameters across gateways, frameworks, and back-end services.

## Attack Surface

- query strings and repeated parameters
- JSON bodies with duplicate keys
- form and multipart submissions
- API gateways, WAFs, and back-end framework parsers

## Key Vulnerabilities

- front-end filter checks one parameter while the back-end honors another
- duplicate keys override role, tenant, or routing values
- hidden parameters unlock internal behavior or bypass validation
- structured formats are normalized differently across components

## Testing Methodology

1. Map where parameters are parsed, normalized, and forwarded
2. Test duplicate keys, conflicting values, and valid plus invalid parameter pairs
3. Compare gateway, application, and downstream service behavior
4. Focus on authz, filter bypass, cache keys, and internal function switches

## Validation Requirements

- include the exact request showing the conflicting parameter set
- show how different layers interpreted the request
- demonstrate the resulting bypass, data leak, or state change
