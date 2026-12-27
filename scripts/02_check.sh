#!/bin/bash
#SBATCH --job-name=check
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

BASE=/data/courses/cancergenomics/2026
CONT=$BASE/containers
TUMOR=$BASE/bam/AD2881.recal.bam
NORMAL=$BASE/bam/AD2882.recal.bam

module load SAMtools            # check exact name: module spider samtools

samtools quickcheck $TUMOR $NORMAL && echo "BAMs OK"
samtools view -H $TUMOR | grep -E "^@SQ|^@PG|^@RG" | head -40
samtools idxstats $TUMOR | head -25

apptainer exec --bind /data $CONT/delly.sif delly --help
apptainer exec --bind /data $CONT/manta_1.6.0.sif configManta.py --help