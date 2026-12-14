#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno15/Lab4
#SBATCH -J lab-python
#SBATCH --cpus-per-task=1
#SBATCH --output=salida-python-%j.out
#SBATCH --mail-type=NONE
#SBATCH --mail-user=MAIL@um.es

echo "Maquina: $(hostname) - $(date)"

module load anaconda/2025.06

for VALUE in 10000000 100000000
do
    echo
    echo "===== value = $VALUE ====="
    time ipython reduc-operation-alumno15.ipynb $VALUE
done

module unload anaconda/2025.06
