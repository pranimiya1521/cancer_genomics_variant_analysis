#!/bin/bash
#SBATCH --job-name=pyclone
#SBATCH --partition=pibu_el8
#SBATCH --ntasks-per-node=4
#SBATCH --mem=16G
#SBATCH --time=01:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

module load Anaconda3/2022.05
source $(conda info --base)/etc/profile.d/conda.sh
conda activate pyclone312

D=/data/users/pkunjal/cancer_genomics/2_structural_variants/clonality

# 40 starting clusters, beta-binomial density, 10 random restarts
pyclone-vi fit -i $D/pyclone_input.tsv -o $D/pyclone.h5 \
  -c 40 -d beta-binomial -r 10 -t 4 --seed 1234

pyclone-vi write-results-file -i $D/pyclone.h5 -o $D/pyclone_results.tsv