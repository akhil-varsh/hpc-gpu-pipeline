# Usage

## Add a user
As root on the controller:

  ./tools/add_user.sh alice "Alice Student"

## Submit a GPU job
  sbatch examples/example_job.sbatch

## Check accounting
  sacct -u alice
  sacctmgr show assoc user=alice

## Monitor
- Open Grafana (http://<head>:3000) and import `monitoring/grafana/dashboards/slurm_overview.json` if not auto-provisioned.

## Email notifications
- Jobs with `#SBATCH --mail-type=BEGIN,END,FAIL` will send email via Postfix running on the head node. Configure `smtp_relay` in `ansible/group_vars/all.yml`.
