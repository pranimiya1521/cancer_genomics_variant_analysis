#!/bin/bash
#SBATCH --job-name=extract
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

BASE=/data/courses/cancergenomics/2026
TUMOR=$BASE/bam/AD2881.recal.bam
NORMAL=$BASE/bam/AD2882.recal.bam
OUT=/data/users/pkunjal/cancer_genomics/2_structural_variants/igv

module load SAMtools

# Format: name  region (pad ~5-25 kb around each SV). Edit this list.
# For translocations, put both breakpoints separated by a space.
while read -r NAME REGION; do
  samtools view -b -h $TUMOR  $REGION > $OUT/${NAME}_tumor.bam
  samtools view -b -h $NORMAL $REGION > $OUT/${NAME}_normal.bam
  samtools index $OUT/${NAME}_tumor.bam
  samtools index $OUT/${NAME}_normal.bam
done << 'LOCI'
inv_chr1 chr1:25278000-25289000 chr1:25404000-25415000
del_chr1 chr1:227889000-227900000 chr1:227985000-227996000
inv_chr9 chr9:83883000-83894000 chr9:85837000-85847000
del_chr2_small chr2:117977000-117987000
dup_chr1_small chr1:56714000-56725000
LOCI