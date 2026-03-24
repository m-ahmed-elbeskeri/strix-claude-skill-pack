---
name: rag-and-document-ingestion
description: RAG security testing covering retrieval filters, document poisoning, file ingestion, citation trust, and tenant-safe knowledge access
---

# RAG And Document Ingestion

Security testing for retrieval-augmented generation and analyst-style document workflows. Focus on ingestion pipelines, metadata filters, citation trust, and tenant isolation.

## Attack Surface

- document upload and parsing pipelines
- chunking, embeddings, vector stores, and hybrid search
- metadata filters for tenant, project, and document visibility
- citation rendering, previews, and export flows
- analyst workbenches that blend retrieved evidence with live tools

## High-Value Targets

- tenant filters enforced only in the UI
- ingestion pipelines that index untrusted content before review
- citations or previews that can reveal unauthorized text
- file-processing workers with broad storage or database access

## Key Vulnerabilities

### Retrieval Filter Bypass

- missing or inconsistent tenant filters in vector search
- filter only applies after retrieval, allowing preview or citation leakage
- global search indices expose document existence through counts, snippets, or IDs

### Document Poisoning

- uploaded content contains hidden instructions for the model or agent
- trusted-source labels can be forged through metadata manipulation
- stale or deleted documents remain retrievable through embeddings or cache

### File Ingestion Abuse

- ingestion workers follow attacker-controlled URLs or nested references
- parsers expose server-side request forgery, traversal, or unsafe macro handling
- import and export paths use signed URLs without tenant binding

### Citation And Preview Leakage

- snippets reveal data from unauthorized documents
- citation links resolve to foreign-tenant resources
- exports bundle documents outside the caller's scope

## Testing Methodology

1. Map upload, ingestion, indexing, retrieval, and export paths
2. Compare retrieval results across users and tenants using the same query
3. Inject hidden instructions into uploaded content and observe model or tool behavior
4. Test delete, revoke, and permission changes for stale retrieval or citation leakage
5. Validate signed URLs, previews, and exports against foreign document IDs

## Validation Requirements

- show the uploaded or retrieved artifact that caused the issue
- demonstrate unauthorized retrieval, citation leakage, or poisoned model behavior
- capture the tenant or role context for each request
- record the failing control: retrieval filter, ingestion policy, preview service, or export path
