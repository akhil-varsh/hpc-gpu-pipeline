#!/bin/bash
#SBATCH --job-name=example_gpu_job
#SBATCH --output=example_job.out
#SBATCH --error=example_job.err
#SBATCH --partition=debug
#SBATCH --gres=gpu:1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=00:30:00
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=<roll>@vnrvjiet.in

module load cuda
srun --gres=gpu:1 ./train.sh
