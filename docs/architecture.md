# Architecture

```mermaid
flowchart LR
  Head[Head Node (slurmctld, NFS, SlurmDBD, Grafana)]
  Head -->|exports /shared| NFS[Shared NFS Filesystem]
  Head -->|collects metrics| Prometheus
  Prometheus --> Grafana[Grafana UI]
  Head --> DB[(MariaDB for SlurmDBD)]
  Head --> Compute01
  Head --> Compute02
  Compute01[Compute nodes (slurmd) with GPUs]
  Compute02
  style Head fill:#f9f,stroke:#333,stroke-width:2px
``` 

Components:
- Munge for authentication
- Slurm controller on head node, slurmd on compute nodes
- GRES config for GPU allocation
- SlurmDBD + MariaDB for accounting
- Prometheus + node_exporter + slurm_exporter for metrics
- Grafana dashboards for per-user accounting and live metrics
