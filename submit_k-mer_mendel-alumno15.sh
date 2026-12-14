#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno15/Lab4
#SBATCH -J lab-kmers
#SBATCH --cpus-per-task=4
#SBATCH --output=salida-kmers-%j.out
#SBATCH --mail-type=NONE

echo "Maquina: $(hostname) - CPUs: $SLURM_CPUS_PER_TASK - $(date)"

module load anaconda/2025.06

export NPROC=$SLURM_CPUS_PER_TASK
export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK

time ipython kmers-optimizado-alumno15.ipynb 1000000 6,10 1000 1000,3000

module unload anaconda/2025.06
