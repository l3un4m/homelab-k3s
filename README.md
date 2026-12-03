# homelab-k3s

GitOps-managed **K3s** homelab cluster reconciled declaratively from this repository with **FluxCD**.

---

## Cluster Overview

| Component | Details |
| :--- | :--- |
| **Node** | `fabio`  |
| **Distribution** | K3s |
| **GitOps Engine** | FluxCD (`flux-system`) |
| **Observability** | `kube-prometheus-stack` (Prometheus, Grafana, Alertmanager) + InfluxDB v2 |
| **Ingress / Networking** | Traefik  |

---

## Repository Structure

All cluster state is declared in YAML manifests and synced automatically by FluxCD:

```text
homelab-k3s/
├── clusters/
│   └── fabio/              # FluxCD entrypoints, GitRepository, and Kustomizations
├── infrastructure/         # Core cluster controllers, networking, and storage classes
├── monitoring/             # kube-prometheus-stack, Grafana dashboards & datasources
└── health/                 # InfluxDB v2 deployment for personal telemetry captured by a health band
