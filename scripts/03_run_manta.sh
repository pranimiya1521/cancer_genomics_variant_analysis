#!/bin/bash
#SBATCH --job-name=manta
#SBATCH --partition=pibu_el8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=6
#SBATCH --mem=48G
#SBATCH --time=03:00:00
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
RUNDIR=/data/users/pkunjal/cancer_genomics/2_structural_variants/manta/run    # must not exist yet

# Step 1: configure
apptainer exec --bind /data,$HOME $CONT/manta_1.6.0.sif \
  configManta.py \
    --normalBam $NORMAL \
    --tumorBam  $TUMOR \
    --referenceFasta $REF \
    --runDir $RUNDIR

# Step 2: run locally on 6 cores (Manta 1.6 needs python2)
apptainer exec --bind /data,$HOME $CONT/manta_1.6.0.sif \
  python2 $RUNDIR/runWorkflow.py -m local -j 6