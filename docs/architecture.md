# MalAPKSniffer Architecture

## Service Boundaries

- `api-gateway`: Public authentication, upload intents, submission acknowledgment, status querying.
- `scan-orchestrator`: Task lifecycle source-of-truth, stage transitions, verdict persistence, analyst ticket bootstrap.
- `hash-reputation`: Fast hash lookups (Redis -> PostgreSQL -> external intel adapter), terminal reputation decisions.
- `static-analyzer`: APK deep static feature extraction + static inference request.
- `dynamic-analyzer`: Isolated sandbox adapter (mock Cuckoo-like) + runtime feature extraction.
- `inference-service`: Model abstraction layer (Triton-ready interface), versioned score responses.
- `fusion-engine`: Weighted fusion + triage classification + enforcement action.
- `notification-service`: WebSocket + FCM adapter + notification persistence.
- `analyst-backend`: Analyst auth, ticket operations, labeling, report exports.
- `analyst-dashboard` (Next.js): Queue + live alert + report/label UX.
- `android-client` (Kotlin): Auth, scan mode selection, local SHA-256, pre-signed upload, asynchronous result subscription.

## Event-Driven Flow

1. Android requests `/v1/scans/upload-url`.
2. API gateway returns `task_id`, deterministic MinIO `object_key`, and pre-signed PUT URL.
3. Client uploads APK binary directly to MinIO.
4. Client submits metadata `/v1/scans/submit` and immediately receives `202 Accepted`.
5. Orchestrator emits `scan.submitted`.
6. Hash reputation emits `reputation.result` and either:
   - Terminal fast verdict, or
   - Publishes `analysis.static.request` + `analysis.dynamic.request`.
7. Static/dynamic analyzers emit `analysis.static.result` and `analysis.dynamic.result`.
8. Fusion engine emits `fusion.final` + `notification.dispatch`.
9. Notification service pushes WebSocket/FCM updates.
10. Orchestrator finalizes stage, persists verdict/artifacts, and opens analyst ticket if needed.

## Security and Secret Handling

- Vault dev bootstrap writes secrets to:
  - `kv/malapksniffer/shared`
  - `kv/malapksniffer/api-gateway`
  - `kv/malapksniffer/analyst-backend`
- Services fetch secrets on startup through shared Vault adapter.
- Internal service APIs are protected with `X-Internal-Token`.
- External/public traffic is routed via Nginx gateway only.

## Storage and Messaging Rules

- Large binaries/artifacts are always in MinIO.
- RabbitMQ carries metadata-only events.
- Redis is used for reputation cache, workflow idempotency, and short-lived fusion state.
- PostgreSQL stores durable task, verdict, analyst, label, and audit data.
