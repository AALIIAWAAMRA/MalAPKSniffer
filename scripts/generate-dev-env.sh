#!/usr/bin/env bash
set -euo pipefail

rand() {
  openssl rand -hex "$1"
}

cat > .env <<ENV
VAULT_DEV_ROOT_TOKEN=$(rand 16)

POSTGRES_DB=malapk
POSTGRES_USER=malapk
POSTGRES_PASSWORD=$(rand 12)

RABBITMQ_DEFAULT_USER=malapk
RABBITMQ_DEFAULT_PASS=$(rand 12)

MINIO_ROOT_USER=minioadmin
MINIO_ROOT_PASSWORD=$(rand 12)

INTERNAL_SERVICE_TOKEN=$(rand 16)
ENV

echo "Wrote .env with fresh local-development secrets."
