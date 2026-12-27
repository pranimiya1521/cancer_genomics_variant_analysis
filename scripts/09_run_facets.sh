#!/bin/bash
#SBATCH --job-name=facets
#SBATCH --partition=pibu_el8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4
#SBATCH --mem=32G
#SBATCH --time=02:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

CONT=/data/courses/cancergenomics/2026/containers
W=/data/users/pkunjal/cancer_genomics/2_structural_variants

mkdir -p $W/facets
apptainer exec --bind /data $CONT/facets-suite-dev.img Rscript $W/scripts/08_facets.R