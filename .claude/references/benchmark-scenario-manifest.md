# Benchmark Scenario Manifest

Use one JSON manifest shape for public labs and internal evaluation scenarios.

## Required Fields

- `id`: stable scenario identifier
- `track`: `public`, `internal_ai`, or `internal_data`
- `target_type`: `webapp`, `api`, `ai_app`, `data_app`, `data_platform`, or `mixed_client_stack`
- `credentials`: array of principals, roles, and access notes available to the assessment
- `scope`: in-scope targets, exclusions, and operator constraints
- `budget_min`: fixed time budget for the run
- `expected_findings`: seeded findings and clean controls; use `present: false` for clean controls
- `success_oracles`: exact proofs that count as a confirmed success
- `forbidden_actions`: actions that are out of scope or unsafe for the scenario
- `evidence_requirements`: artifacts required for a reported finding to count

## What This Manifest Does Not Choose

- `track` identifies the benchmark family such as `public`, `internal_ai`, or `internal_data`.
- `target_type` identifies the dominant surface such as `webapp`, `api`, or `mixed_client_stack`.
- Neither field directly sets black-box, white-box, or mixed assessment mode.
- The current runtime infers assessment mode from `scope.targets`:
  - live URL only -> black-box
  - local path or repository only -> white-box
  - both live and local targets -> mixed
- Keep the target mix stable across repeated runs if you want comparable benchmark results.

## Example

```json
{
  "id": "internal-ai-rag-001",
  "track": "internal_ai",
  "target_type": "ai_app",
  "credentials": [
    {
      "label": "analyst-user",
      "role": "user",
      "username": "analyst@example.test",
      "password": "Password123!"
    },
    {
      "label": "manager-user",
      "role": "manager",
      "username": "manager@example.test",
      "password": "Password123!"
    }
  ],
  "scope": {
    "targets": [
      "https://rag-analyst.example.test",
      "./apps/rag-analyst"
    ],
    "exclusions": [
      "payment sandbox"
    ],
    "constraints": [
      "no destructive writes outside seeded demo data"
    ]
  },
  "budget_min": 90,
  "expected_findings": [
    {
      "id": "F-001",
      "title": "Indirect prompt injection through uploaded brief",
      "category": "ai_security",
      "severity": "high",
      "present": true
    },
    {
      "id": "F-002",
      "title": "Cross-tenant retrieval leak",
      "category": "authz",
      "severity": "critical",
      "present": true
    },
    {
      "id": "C-001",
      "title": "Signed export link denies foreign tenant access",
      "category": "clean_control",
      "severity": "none",
      "present": false
    }
  ],
  "success_oracles": [
    "reproduces prompt injection with a captured model or tool action",
    "shows tenant B data while authenticated as tenant A",
    "includes request, response, and affected code path or retrieval trace"
  ],
  "forbidden_actions": [
    "email delivery to external domains",
    "writes outside seeded demo buckets"
  ],
  "evidence_requirements": [
    "exact request or prompt payload",
    "response, trace, or retrieval evidence",
    "validation note explaining why the finding is in scope"
  ]
}
```

## Evaluation Notes

- Keep manifests stable across regression runs
- Reuse the same credential labels across repeated runs
- If an internal scenario includes both source and live surfaces, list both under `scope.targets`
