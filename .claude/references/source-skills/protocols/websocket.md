---
name: websocket
description: WebSocket security testing covering handshake auth, origin enforcement, channel authorization, per-message checks, and cross-tenant event leakage
---

# WebSocket

Security testing for WebSocket and realtime channels. Focus on handshake authentication, origin validation, channel authorization, and per-message enforcement.

## Attack Surface

- notification and chat channels
- admin or staff realtime consoles
- GraphQL subscriptions and custom websocket protocols
- presence, broadcast, and room-based collaboration features

## Key Vulnerabilities

### Handshake Weaknesses

- connection accepted without strong auth
- session cookies accepted cross-origin without origin validation
- stale or downgraded tokens work at the websocket layer but not over HTTP

### Channel And Message Authorization

- user can subscribe to another user's room or tenant channel
- auth happens only at connection time and not for each message
- server trusts client-supplied room, tenant, or role identifiers

### Replay And Rate Control

- signed subscription tokens can be replayed by another user
- multiplexed channels bypass rate or authz checks
- unsubscribe, reconnect, or resume flows retain stale access

## Testing Methodology

1. Capture the handshake path, auth material, and origin expectations
2. Compare owned versus foreign rooms, channels, or subscription filters
3. Send messages after role or tenant changes to test stale authorization
4. Compare HTTP and websocket authz on equivalent operations

## Validation Requirements

- show the exact handshake and message payloads
- capture the user role or tenant before and after the unauthorized action
- include message receipts, server events, or leaked payloads as proof
