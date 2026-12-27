#!/bin/bash
#SBATCH --job-name=delly
#SBATCH --partition=pibu_el8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=6
#SBATCH --mem=48G
#SBATCH --time=04:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

BASE=/data/courses/cancergenomics/2026
CONT=$BASE/containers
TUMOR=$BASE/bam/AD2881.recal.bam
NORMAL=$BASE/bam/AD2882.recal.bam
REF=/data/courses/cancergenomics/2026/references/Homo_sapiens_assembly38.fasta
OUT=/data/users/pkunjal/cancer_genomics/2_structural_variants/delly

export OMP_NUM_THREADS=6

mkdir -p $OUT

# Step 1: joint SV calling on tumor + normal
apptainer exec --bind /data,$HOME $CONT/delly.sif \
  delly sr -g $REF -o $OUT/AD2881_AD2882.bcf $TUMOR $NORMAL

# Step 2: sample sheet (tab-separated; names must match the @RG SM tags from 01_check)
printf "AD2881\ttumor\nAD2882\tcontrol\n" > $OUT/samples.tsv

# Step 3: somatic filter
apptainer exec --bind /data,$HOME $CONT/delly.sif \
  delly filter -f somatic -o $OUT/AD2881_AD2882.somatic.bcf \
    -s $OUT/samples.tsv $OUT/AD2881_AD2882.bcf