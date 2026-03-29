# Kubernetes Notes

This folder includes starter manifests for moving local docker-compose services to Kubernetes.

Suggested split:

- `namespace.yaml`
- `secrets` via External Secrets + Vault integration
- one Deployment + Service per backend service
- StatefulSets for PostgreSQL/RabbitMQ/Redis/MinIO (or managed equivalents)
- Ingress for `api-gateway` and analyst dashboard
- NetworkPolicies restricting east-west traffic

A production migration should replace dev-mode Vault and compose-provisioned stateful services.
