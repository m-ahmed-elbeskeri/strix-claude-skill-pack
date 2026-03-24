---
name: oauth-oidc-sso
description: OAuth, OpenID Connect, and federated SSO security testing covering redirect validation, state and nonce handling, PKCE, token validation, and session federation drift
---

# OAuth / OIDC / SSO

Security testing for OAuth 2.0, OpenID Connect, and federated login flows. Focus on redirect handling, token validation, session boundaries, and identity binding between the identity provider and the relying application.

## Attack Surface

- authorization code, refresh, device, and logout flows
- OIDC ID tokens and userinfo endpoints
- SSO bridges that exchange external identity for local sessions
- account-linking, invitation, and tenant-selection flows

## Key Vulnerabilities

### Redirect And Callback Abuse

- weak redirect URI matching
- wildcard or path-prefix validation
- open redirect chains into the registered callback

### State, Nonce, And PKCE Failures

- missing or reusable `state`
- weak or absent `nonce` in OIDC
- PKCE downgrade or accepting plain verifiers where S256 is expected

### Token Validation Confusion

- ID token accepted as an API bearer token
- missing issuer or audience checks
- accepting tokens from another client, tenant, or environment
- weak `kid` handling or dynamic JWKS trust

### Session Federation Drift

- logout only clears the local app or only clears the identity provider
- role or tenant changes do not invalidate existing sessions
- account linking binds the wrong subject or tenant

## Testing Methodology

1. Map the full login, refresh, logout, and account-linking flow
2. Test callback and redirect validation with controlled variants
3. Replay or mutate `state`, `nonce`, PKCE, and token claims
4. Compare app-session behavior before and after logout, role change, or tenant switch

## Validation Requirements

- show the exact redirect, token, or session mutation used
- demonstrate unauthorized login, account linkage, or cross-tenant session reuse
- capture both the identity-provider and application-side effect where possible
