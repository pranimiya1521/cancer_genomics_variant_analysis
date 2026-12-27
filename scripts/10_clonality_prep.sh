#!/bin/bash
#SBATCH --job-name=clon_prep
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

module load BCFtools

W=/data/users/pkunjal/cancer_genomics/2_structural_variants
mkdir -p $W/clonality

VCF=/data/courses/cancergenomics/2026/VEP/input/Panagiotis_Chouvardas_2026/AD2881.PASS.vcf.gz
TS=AD2881

# PASS SNVs only, with ref and alt read counts from AD
bcftools view -f PASS -v snps -s $TS $VCF \
 | bcftools query -f '%CHROM\t%POS\t%REF\t%ALT[\t%AD]\n' \
 | awk -F'\t' '{split($5,a,","); print $1"\t"$2"\t"$3"\t"$4"\t"a[1]"\t"a[2]}' \
 > $W/clonality/snv_counts.tsv

wc -l $W/clonality/snv_counts.tsv
head -3 $W/clonality/snv_counts.tsv