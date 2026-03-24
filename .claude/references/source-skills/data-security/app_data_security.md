---
name: app-data-security
description: Application data security testing covering Postgres and MySQL-backed web apps, GraphQL and report flows, row and column access control, exports, backups, and signed URLs
---

# App Data Security

Security testing for application-backed data paths. Focus on row and column access control, report and export flows, signed URLs, backups, and admin data tooling around web applications.

## Attack Surface

- database-backed REST and GraphQL endpoints
- reporting, search, and export flows
- admin and support data tools
- import, backup, restore, and file-based data exchange
- signed URLs and object-backed data attachments

## High-Value Targets

- cross-tenant reads in list, search, and report endpoints
- row filters that exist in one API path but not another
- exports or backups generated with service credentials
- signed URLs that do not bind to user, tenant, or object scope

## Key Vulnerabilities

### Row And Column Authorization Drift

- list endpoints filter correctly but detail, search, or export paths do not
- GraphQL edges expose fields hidden in REST or vice versa
- admin reports include foreign-tenant rows or extra columns

### Service Role And Export Abuse

- export or reporting jobs run with privileged database or storage credentials
- support tools trust client-supplied user IDs, tenant IDs, or date filters
- scheduled exports can be replayed or retrieved by another tenant

### Backup And Import Gaps

- backups are downloadable without strong authorization
- restore or import endpoints accept files that overwrite ownership fields
- seed, demo, or archive endpoints expose historical sensitive data

### Signed URL Misuse

- URLs are long-lived, reusable, or not bound to the requesting tenant
- path or filename changes can reach foreign objects
- previews or thumbnail services leak existence or content

## Testing Methodology

1. Build a resource by action by principal matrix across API, GraphQL, reports, and storage
2. Compare owned versus foreign rows, exports, and signed URLs for each role
3. Test search, pagination, reporting, and backup paths separately from primary CRUD APIs
4. Trace whether service credentials bypass row or tenant filters
5. Confirm any leak through a durable artifact such as exported rows, downloaded files, or signed-object access

## Validation Requirements

- show the exact query, export, or signed URL that crosses a row, column, or tenant boundary
- include both the requesting principal and the affected tenant or object
- note whether the failure is in API authz, reporting, background jobs, or storage binding
- capture durable evidence such as downloaded content, response rows, or generated artifacts
