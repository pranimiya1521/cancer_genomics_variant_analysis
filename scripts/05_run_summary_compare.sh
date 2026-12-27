#!/bin/bash
#SBATCH --job-name=compare
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

W=/data/users/pkunjal/cancer_genomics/2_structural_variants
module load BCFtools            # module spider bcftools
module load BEDTools            # module spider bedtools (if available)

# PASS-only, compressed + indexed
bcftools view -f PASS $W/manta/run/results/variants/somaticSV.vcf.gz -Oz -o $W/manta/manta.somatic.pass.vcf.gz
bcftools view -f PASS $W/delly/AD2881_AD2882.somatic.bcf          -Oz -o $W/delly/delly.somatic.pass.vcf.gz
bcftools index -t $W/manta/manta.somatic.pass.vcf.gz
bcftools index -t $W/delly/delly.somatic.pass.vcf.gz

# Counts per type
for t in manta delly; do
  echo "== $t"
  bcftools query -f '%INFO/SVTYPE\n' $W/$t/$t.somatic.pass.vcf.gz | sort | uniq -c | sort -nr
done

# Table of all calls for plotting (tool, chrom, pos, end, type, len)
for t in manta delly; do
  bcftools query -f "$t\t%CHROM\t%POS\t%INFO/END\t%INFO/SVTYPE\t%INFO/SVLEN\n" \
    $W/$t/$t.somatic.pass.vcf.gz
done > $W/all_calls.tsv

# Overlap of deletions (50% reciprocal)
for t in manta delly; do
  bcftools query -i 'INFO/SVTYPE="DEL"' -f '%CHROM\t%POS\t%INFO/END\n' \
    $W/$t/$t.somatic.pass.vcf.gz > $W/$t/$t.DEL.bed
done
echo "DELs shared (manta in delly):"
bedtools intersect -a $W/manta/manta.DEL.bed -b $W/delly/delly.DEL.bed -f 0.5 -r -u | wc -l