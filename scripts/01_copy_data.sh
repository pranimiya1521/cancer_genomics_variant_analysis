#!/bin/bash
#SBATCH --job-name=copy_data
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

# using a slurm job to run this coz cp -r took too long

SRC=/data/courses/cancergenomics/2026
DST=/data/users/pkunjal/cancer_genomics/2_structural_variants/data
rsync -av --progress $SRC/bam $SRC/containers $SRC/facets $DST/