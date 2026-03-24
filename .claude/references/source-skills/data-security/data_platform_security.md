---
name: data-platform-security
description: Data platform security testing covering warehouses, pipelines, object storage, service accounts, orchestration, notebooks, and cross-environment credential drift
---

# Data Platform Security

Security testing for warehouse and pipeline environments. Focus on service accounts, object storage, orchestration, notebook execution, and credential drift across development, staging, and production data systems.

## Attack Surface

- warehouse query surfaces and BI connectors
- orchestration systems such as schedulers and workflow engines
- dbt or transformation jobs and generated artifacts
- object storage buckets used for staging, exports, or checkpoints
- notebooks, Spark-style execution surfaces, and shared compute clusters
- secrets stores, environment variables, and service principals

## High-Value Targets

- service accounts with broad read or write access across projects
- pipeline jobs that can be parameter-tampered into foreign datasets
- object storage with public, shared, or cross-environment exposure
- notebook or job execution paths that let one user run code in a broader context

## Key Vulnerabilities

### Service Account Misuse

- long-lived credentials in code, configs, or notebooks
- staging credentials can reach production data
- jobs use shared service accounts instead of principal-bound credentials

### Orchestration And Job Abuse

- workflow parameters accept foreign dataset, tenant, or bucket identifiers
- rerun, backfill, or debug endpoints bypass normal approval controls
- job logs expose query text, secrets, or sampled sensitive records

### Storage And Data Exchange

- staging buckets expose raw extracts, manifests, or checkpoint files
- signed URLs or presigned uploads are reusable across tenants or environments
- import paths trust manifest files or schema metadata supplied by the caller

### Notebook And Compute Isolation

- shared notebooks expose another user's secrets, temp files, or query results
- Spark or SQL execution contexts persist credentials across sessions
- result caches and temp tables leak across users or environments

## Testing Methodology

1. Map identities, service accounts, datasets, buckets, and orchestration roles
2. Test environment boundaries between dev, staging, and prod
3. Probe job parameters, reruns, exports, and notebook execution for foreign-scope access
4. Inspect logs, artifacts, and temp storage for leaked secrets or sensitive data
5. Validate any boundary break with the smallest durable proof

## Validation Requirements

- show the specific credential, job, bucket, or notebook context involved
- capture the foreign dataset, object, or environment reached
- document whether the failure is identity binding, orchestration authz, storage policy, or compute isolation
- keep proofs reversible and avoid destructive pipeline changes
