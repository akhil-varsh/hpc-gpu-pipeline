#!/bin/bash
# Create a Slurm partition and set GPUs per node via sacctmgr / scontrol
set -euo pipefail
PART=${1:-gpu}
NODES=${2:-ALL}
MAXTIME=${3:-INFINITE}
if [ "$USER" != "root" ]; then
  echo "Run as root or via sudo"
  exit 1
fi
scontrol create PartitionName=$PART Nodes=$NODES Default=NO MaxTime=$MAXTIME State=UP
echo "Partition $PART created (Nodes=$NODES)"
