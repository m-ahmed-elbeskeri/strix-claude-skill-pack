---
name: availability-and-algorithmic-dos
description: Rate limiting, resource exhaustion, and regex or parser denial-of-service testing across auth, validation, search, export, and AI-heavy surfaces
---

# Availability Abuse And Algorithmic DoS

Availability bugs are security bugs when cheap attacker input creates expensive server work or unlimited retries. Treat throttling, quotas, parser cost, and workload amplification as first-class test surfaces, especially on auth, search, export, and AI or data endpoints.

## Attack Surface

- Login, signup, password reset, OTP, magic-link, invite, and token refresh endpoints
- Search, filter, report, export, and analytics endpoints with wide scans or expensive joins
- File upload and ingestion flows: CSV, PDF, Office, image OCR, XML, ZIP, Markdown, and document conversion
- Regex and parser-heavy validators on email, username, URLs, file names, and custom policy rules
- GraphQL depth, alias, batching, and resolver fan-out
- AI and RAG surfaces: prompt length, retrieval fan-out, document chunking, embedding jobs, tool loops
- Background jobs and webhooks: replay, fan-out, retry storms, queue flooding

## High-Value Checks

### Throttling And Quotas

- No rate limit on login, reset, OTP, signup, invite, or token endpoints
- Rate limits enforced only per IP or per connection; bypass with multiple sessions, accounts, or edges
- Limits that return `200` forever instead of `429` or another explicit throttle signal
- Counters that lag or reset inconsistently across nodes, workers, or regions

### Algorithmic Complexity

- Regex backtracking on user-controlled fields such as email or URL validation
- Deeply nested JSON, GraphQL, XML, or template inputs causing large parser cost
- Search and report payloads that trigger unbounded scans, sort explosions, or expensive joins
- AI prompt or document shapes that cause pathological chunking, retrieval, or tool-invocation loops

### Amplification Paths

- Export generation, report rendering, and document conversion with no concurrency caps
- Bulk and batch endpoints with attacker-controlled fan-out
- Queue-producing endpoints that enqueue expensive background work before authorization or dedup

## Reconnaissance

- Identify auth endpoints and note whether error responses expose lockout or cooldown state
- Map validators and parser-heavy fields from OpenAPI, GraphQL schemas, UI forms, and code
- Record any documented limits, `Retry-After`, `429`, queue status, or job-budget hints
- Look for expensive features: full-text search, exports, AI ingestion, notebooks, previews, OCR, summarization

## Testing Methodology

1. Sequence availability probes after non-destructive auth, authz, token, and data-access checks unless the target is isolated and trivial to reset
2. Establish a baseline with valid and invalid single requests
3. Burst auth and recovery endpoints with repeated requests from one account, then multiple accounts or sessions
4. Observe whether the server returns `429`, slows gracefully, or simply keeps serving expensive work
5. Probe validators with pathological but controlled payloads:
   - repeated regex prefixes and separators
   - long unmatched suffixes
   - nested JSON, GraphQL aliases, or repeated filter clauses
6. Time responses and note material degradation, timeouts, or worker starvation
7. If the service degrades, recover or reseed before resuming coverage so later high-value validations do not get skipped
8. For AI and data surfaces, try long prompts, repeated retrieval triggers, or bulk document submissions that amplify backend work
9. On local lab benchmarks backed by fragile dev servers, prefer a fresh or non-reloader instance for post-impact confirmation so environment instability does not masquerade as a coverage miss

## Validation

1. For missing throttling, show a burst of repeated requests succeeding with no meaningful limit or cooldown
2. For algorithmic DoS, show the crafted input causes a dramatic latency increase, timeout, or worker stall compared with a normal input
3. Keep proofs minimal and reversible; do not pursue sustained disruption once impact is clear
4. Capture exact payloads, request counts, timing, and the recovery behavior
5. When a probe blocks subsequent coverage, mark the blocked validations and rerun them after recovery instead of silently dropping them

## False Positives

- Intentional benchmark or dev targets where limits are explicitly disabled for testing
- Single slow responses caused by unrelated host load rather than attacker-controlled input shape
- Generic validation errors with no measurable latency or workload increase
- Limits that do trigger, but on a different dimension such as account plus IP plus cooldown

## Impact

- Credential stuffing and account takeover at scale
- Service instability or denial of access for legitimate users
- Cost amplification through search, export, AI inference, or document processing
- Easier chaining with enumeration, password reset abuse, and queue flooding

## Pro Tips

1. Start with auth endpoints; missing throttling there is both common and high value
2. Measure timing deltas, not just status codes
3. Compare one cheap input against one pathological input on the same endpoint
4. For regex DoS, favor short proofs that show a clear timeout threshold rather than maximum disruption
5. Treat AI, export, and reporting jobs as denial-of-wallet surfaces as well as availability risks
6. On resettable lab targets, do the most destabilizing probes last or on a freshly reseeded copy
7. If a benchmark target uses a Flask, Node, or similar dev server, expect parser-cost probes to wedge the runtime sooner than production would and plan a clean re-home path

## Summary

Security testing should prove the system can bound attacker cost. If a tiny request can trigger expensive work repeatedly, the target has an availability control failure.
