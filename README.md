# Slurm HPC Cluster — Ansible deployment

Purpose: scaffold and automation for a Slurm-based GPU HPC cluster (head + compute nodes) with GRES GPU allocation, shared NFS filesystem, Slurm accounting (SlurmDBD + MariaDB), Prometheus + Grafana monitoring, and email notifications via Postfix.

Features
- Automated Ansible playbooks to provision head and compute nodes
- GRES-based GPU allocation and cgroups enforcement
- Shared `/shared` via NFS exported from the head node
- SlurmDBD + MariaDB for per-user accounting (`sacct` / `sacctmgr`)
- Prometheus exporters + Grafana dashboards for per-user resource metrics
- Job lifecycle email notifications (Postfix relay)

Quick start (production/on‑prem)
1. Edit `ansible/inventory/hosts.ini` and `ansible/group_vars/all.yml` with hostnames and secrets.
2. Run: `make deploy` (requires passwordless SSH from Ansible controller to hosts).

What I created
- `ansible/` — inventory, site playbook, role skeletons
- `configs/` — Slurm config templates
- `monitoring/` — Prometheus + Grafana dashboard templates
- `tools/` — helper scripts (add users, account creation, job notify wrapper)
- `examples/` — example `sbatch` job demonstrating GPU + email

Next steps / checklist
1. Provide real hostnames/IPs in `ansible/inventory/hosts.ini`.
2. Set secure passwords and SMTP relay settings in `ansible/group_vars/all.yml`.
3. Run `make deploy` from an Ansible controller machine.

For usage examples see `docs/usage.md` and `examples/example_job.sbatch`.
