# High-Impact Priorities

Prioritize:

- broken access control and IDOR
- auth, OAuth, OIDC, and session weaknesses
- exposed public artifacts and misconfigurations: Swagger or GraphiQL UIs, common files, directory listings, stack traces, and weak cookie flags
- login, reset, and token-endpoint throttling failures
- SQLi, parser differentials, and related injection
- SSRF, XXE, signed export abuse, and internal pivots
- XSS with privileged impact
- request smuggling and cache poisoning on exposed entry points
- regex or parser-driven denial of service on exposed validators, search, export, and AI ingestion paths
- prompt injection, retrieval leakage, and unsafe agent tool use
- data export, reporting, and cross-tenant storage leakage
- RCE and command execution
- business logic and race conditions
