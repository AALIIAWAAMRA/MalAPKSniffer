# 🛡️ MalAPKSniffer

**MalAPKSniffer** is a production-oriented, event-driven platform for detecting malicious Android APKs.
It combines static analysis, dynamic sandboxing, threat intelligence, and machine learning inference to deliver accurate, scalable, and real-time malware detection.

---

## 🚀 Overview

MalAPKSniffer is designed with **security, scalability, and modularity** in mind.
It follows a **microservices + event-driven architecture**, ensuring that APK analysis is asynchronous, fault-tolerant, and extensible.

The platform supports:

* Real-time malware detection
* Deep behavioral analysis
* Analyst-driven triage and labeling
* Secure handling of binary artifacts
* ML-based risk scoring and classification

---

## 🧠 Core Architecture

```text
Client → Traefik (Edge Router) → API Gateway → Internal Services → Message Bus → Analysis Pipeline → Inference → Fusion → Notification
```

### Key Principles

* **Zero trust between services**
* **Asynchronous processing (no blocking requests)**
* **Separation of concerns (analysis vs inference vs orchestration)**
* **No binary transfer via message queues**
* **Secure secret management via Vault**

---

## ✨ Key Features

### 🔐 Secure APK Handling

* Direct upload to object storage (MinIO) using **pre-signed URLs**
* No APK binaries pass through backend services
* Deterministic object keys based on SHA-256

---

### ⚡ Fast Reputation Path

* Multi-layer lookup:

  * Redis (cache)
  * PostgreSQL (reputation DB)
  * External threat intelligence (adapter-based)
* Immediate verdict for known malware

---

### 🔍 Multi-Phase Analysis

#### 1. Static Analysis

* Manifest parsing
* DEX inspection
* Permission and API usage extraction
* IOC extraction (URLs, IPs, strings)

#### 2. Dynamic Analysis

* Sandbox execution
* Network traffic capture (PCAP)
* System call monitoring
* Behavioral indicators

---

### 🤖 Machine Learning Inference

* Feature vectors generated from static/dynamic analysis
* Abstract inference layer (Triton-ready)
* Model versioning support

---

### 🧮 Risk Fusion Engine

* Combines:

  * Reputation score
  * Static analysis
  * Dynamic behavior
  * Heuristics
* Produces:

  * Final verdict
  * Risk score
  * Recommended action

---

### 📡 Real-Time Notifications

* WebSocket updates
* Firebase Cloud Messaging (FCM)
* Analyst alerts for high-risk samples

---

### 👨‍💻 Analyst Platform

* Next.js dashboard
* Task queue and triage
* Sample inspection and reporting
* Labeling for model retraining

---

### 🔑 Secrets Management

* Centralized via HashiCorp Vault
* No hardcoded credentials
* Runtime secret injection

---

## 🧱 Monorepo Structure

```text
apps/
  android-client/        # Kotlin mobile app
  analyst-dashboard/     # Next.js frontend

services/
  api-gateway/           # Public API entry point
  scan-orchestrator/     # Workflow coordinator
  hash-reputation/       # Fast-path lookup
  static-analyzer/       # Deep static analysis
  dynamic-analyzer/      # Sandbox execution
  fusion-engine/         # Risk scoring & verdict
  notification-service/  # Push + WebSocket updates
  inference-service/     # ML inference abstraction
  analyst-backend/       # Analyst APIs

libs/
  common/                # Shared utilities
  contracts/             # API schemas (OpenAPI)

infra/
  docker/                # Docker compose setup
  traefik/               # Edge routing layer
  postgres/
  redis/
  rabbitmq/
  minio/
  vault/
  k8s/                  # Kubernetes manifests (optional)

docs/
tests/
```

---

## 🔄 End-to-End Workflow

1. Client requests upload URL
2. Gateway returns:

   * `task_id`
   * pre-signed upload URL
3. APK uploaded directly to object storage
4. Client submits metadata → receives `202 Accepted`
5. Orchestrator emits `scan.submitted` event
6. Hash reputation service evaluates sample
7. Unknown samples → static + dynamic analysis
8. Feature vectors → inference service
9. Fusion engine computes final verdict
10. Notification service pushes results
11. Analyst ticket created (if needed)

---

## 🧪 Local Development

### 1️⃣ Generate environment

```bash
./scripts/generate-dev-env.sh
```

---

### 2️⃣ Start the platform

```bash
docker compose --env-file .env -f infra/docker/docker-compose.yml up --build -d
```

or:

```bash
make up
```

---

### 3️⃣ Access Services

| Service           | URL                                                                |
| ----------------- | ------------------------------------------------------------------ |
| API Gateway       | [http://localhost:8080](http://localhost:8080)                     |
| Analyst Dashboard | [http://localhost:3000](http://localhost:3000)                     |
| Traefik Dashboard | [http://localhost:8080/dashboard](http://localhost:8080/dashboard) |
| RabbitMQ          | [http://localhost:15672](http://localhost:15672)                   |
| MinIO Console     | [http://localhost:9001](http://localhost:9001)                     |
| Vault             | [http://localhost:8200](http://localhost:8200)                     |

---

### 4️⃣ Default Credentials (Dev Only)

* Client: `demo-client / password`
* Analyst: `analyst@example.local / password`

---

## 📜 API Contracts

* Public API:
  `libs/contracts/contracts/openapi/public-api.yaml`

* Analyst API:
  `libs/contracts/contracts/openapi/analyst-api.yaml`

---

## 🧪 Testing

```bash
make test
```

Includes:

* Unit tests (fusion, reputation)
* Integration pipeline tests
* Contract validation

---

## ⚙️ Infrastructure Components

| Component                      | Role                                |
| ------------------------------ | ----------------------------------- |
| Traefik                        | Edge routing + entry point          |
| RabbitMQ                       | Event-driven communication          |
| Redis                          | Caching + fast lookups              |
| PostgreSQL                     | Persistent storage                  |
| MinIO                          | APK + artifact storage              |
| HashiCorp Vault                | Secret management                   |
| NVIDIA Triton Inference Server | Model inference (optional/advanced) |

---

## 🔐 Security Considerations

* No direct access to internal services
* All traffic routed via Traefik + API Gateway
* APKs never pass through message queues
* Secrets are never stored in code
* Services communicate over internal network only
* Input validation before analysis and inference

---

## 📚 Documentation

* Architecture: `docs/architecture.md`
* Payloads: `docs/sample-payloads.md`

---

## 🧠 Design Philosophy

MalAPKSniffer is built to reflect **real-world malware detection systems**, not simplified demos.

It emphasizes:

* Isolation of untrusted code (sandboxing)
* Defense-in-depth
* Observability and traceability
* Replaceable ML components
* Analyst-in-the-loop workflows

---

## ⚠️ Disclaimer

This project is intended for:

* Security research
* Educational purposes
* Defensive cybersecurity development

Do not use it for unauthorized analysis of third-party applications.

---

## 🤝 Contribution

Contributions are welcome.
Focus areas:

* Detection improvements
* Sandbox enhancements
* ML models
* Security hardening

