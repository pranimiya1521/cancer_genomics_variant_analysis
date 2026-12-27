#!/bin/bash
#SBATCH --job-name=wally
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --mail-user=pranamya.kunjal@students.unibe.ch
#SBATCH --mail-type=end
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

CONT=/data/courses/cancergenomics/2026/containers
REF=/data/courses/cancergenomics/2026/references/Homo_sapiens_assembly38.fasta
IGV=/data/users/pkunjal/cancer_genomics/2_structural_variants/igv
PLOTS=/data/users/pkunjal/cancer_genomics/2_structural_variants/wally_plots

mkdir -p $PLOTS
cd $PLOTS

# Format: name  region (one line per breakpoint)
while read -r NAME REGION; do
  mkdir -p $PLOTS/$NAME
  cd $PLOTS/$NAME
  apptainer exec --bind /data $CONT/wally.sif wally region \
    -r $REGION -g $REF \
    $IGV/${NAME%%_bp*}_tumor.bam $IGV/${NAME%%_bp*}_normal.bam
done << 'LOCI'
inv_chr1_bp1 chr1:25278000-25289000
inv_chr1_bp2 chr1:25404000-25415000
inv_chr9_bp1 chr9:83883000-83894000
inv_chr9_bp2 chr9:85837000-85847000
del_chr1_bp1 chr1:227889000-227900000
del_chr1_bp2 chr1:227985000-227996000
LOCI
