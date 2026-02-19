#!/bin/bash
# Copied helper for Prolog/Epilog — same behavior as tools/job_notify.sh
JOB_ID=${SLURM_JOB_ID:-unknown}
JOB_USER=${SLURM_JOB_USER:-unknown}
JOB_NAME=${SLURM_JOB_NAME:-unknown}
JOB_STATE=${SLURM_JOB_STATE:-$1}
SUBJECT="[Slurm] Job ${JOB_ID} (${JOB_NAME}) - ${JOB_STATE}"
BODY="Job: ${JOB_NAME}\nID: ${JOB_ID}\nUser: ${JOB_USER}\nState: ${JOB_STATE}\nHost: $(hostname)\n"
TO=${SLURM_JOB_EMAIL:-${JOB_USER}@example.edu}
echo -e "$BODY" | mail -s "$SUBJECT" "$TO"
