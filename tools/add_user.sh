#!/bin/bash
# Add a Linux user and Slurm accounting entry (requires root + slurmdbd)
set -euo pipefail
if [ "$#" -lt 1 ]; then
  echo "Usage: $0 username [Full Name]"
  exit 1
fi
USER=$1
FULLNAME=${2:-"$1"}
useradd -m -s /bin/bash "$USER" || true
passwd -l "$USER" || true
# Add to slurm accounting (requires sacctmgr and slurmdbd running)
if command -v sacctmgr >/dev/null 2>&1; then
  sacctmgr show user name=$USER >/dev/null 2>&1 || sacctmgr add user $USER DefaultAccount=ALL
  echo "Added Slurm accounting user: $USER"
else
  echo "sacctmgr not found — please run the sacctmgr commands on the controller."
fi
