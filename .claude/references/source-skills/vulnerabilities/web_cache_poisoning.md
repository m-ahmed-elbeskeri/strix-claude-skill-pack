---
name: web-cache-poisoning
description: Web cache poisoning and deception testing covering cache-key confusion, header normalization, auth leakage, and stored cross-user impact
---

# Web Cache Poisoning

Security testing for cache layers in front of dynamic applications. Focus on cache-key confusion, unkeyed inputs, and storing privileged or attacker-controlled responses.

## Attack Surface

- CDNs and reverse proxies
- framework-level caches and edge runtimes
- cached HTML, JSON, redirects, and error pages
- auth and tenant-specific routes exposed through shared caches

## Key Vulnerabilities

- unkeyed headers, query parameters, or path variants influence cached output
- cache stores authenticated or tenant-specific responses
- cache deception exposes private files through crafted paths
- poisoning chains with request smuggling, host-header abuse, or origin reflection

## Testing Methodology

1. Identify cached routes and keying behavior
2. Probe for unkeyed inputs such as headers, query params, and path rewrites
3. Test whether privileged, tenant-specific, or attacker-controlled responses are cached
4. Confirm whether another client receives the poisoned or leaked response

## Validation Requirements

- include the poison request and the victim retrieval request
- capture cache headers and body differences
- document whether the impact is XSS, data leakage, auth leakage, or route confusion
