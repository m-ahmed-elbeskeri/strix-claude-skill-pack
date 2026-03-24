---
name: http-request-smuggling
description: HTTP request smuggling testing covering parser differentials, front-end and back-end desync, cache poisoning, and auth bypass paths
---

# HTTP Request Smuggling

Security testing for front-end and back-end parser differentials. Focus on desynchronization between proxies, load balancers, CDNs, and application servers.

## Attack Surface

- proxy to origin chains
- HTTP/2 to HTTP/1 downgrades
- auth gateways in front of application servers
- cache layers in front of dynamic routes

## Key Vulnerabilities

- `CL.TE`, `TE.CL`, or duplicate length header differentials
- whitespace or chunk-extension parsing differences
- HTTP/2 pseudo-header or downgrade confusion
- queue poisoning leading to auth bypass, cache poisoning, or response mix-ups

## Testing Methodology

1. Fingerprint the proxy chain and supported HTTP versions
2. Start with low-impact timing and desync probes
3. Escalate only when there is evidence of queue poisoning or parser drift
4. Test for downstream auth bypass, cache poisoning, or victim-response capture

## Validation Requirements

- include the exact payload pair and the observed differential
- show a concrete downstream effect such as cache poisoning, auth bypass, or response corruption
- keep proofs minimal and reversible
