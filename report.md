# Somatic structural variants in a primary tongue tumor (AD2881) with matched adjacent normal (AD2882)

**Course:** Cancer Genomics, HS 2026 | **Name:** Pranamya Kunjal | **Reg. no.:** 25-123-134

## 1. Background and aim

The aim of this practical part is to call somatic structural variants (SV) from WGS of a tumor/normal pair. The samples are of tongue cancer collected from a clinically early-stage patients, with AD2881 being the primary tumor tissue and AD2882 being the paired adjacent tongue tissue. The data is aligned to hg38. The signals used in detecting SVs are: 1) discordant read pairs (based on unexpected distance or orientation), 2) split reads (where one read aligns to both sides of a breakpoints), and 3) read depth. 

## 2. Results

### 2.1 SV calls

| Type | Manta | DELLY |
| --- | --- | --- |
| BND | 14 | 2 |
| DEL | 1 | 4 |
| DUP | 2 | 0 |
| INV | 0 | 2 |
| **Total** | **17** | **8** |

**Table 1.** PASS somatic records per caller.

Manta reported 17 somatic records after filtering for PASS, but since it writes a junction between distant positions as two breakend (BND) records, the total events reported is 10. DELLY reported 8 events. The two callers share one event (chr1, 25.28 to 25.41 Mb), giving 17 distinct events in total. No deletion overlapped between the callers at 50% reciprocal overlap, but with Manta reporting only one deletion, this does not result to much of an insight. 

### 2.2 Read support and classification

Read counts were taken separately for tumor and normal, where split reads locate a breakpoint more precisely than read pairs. Because the calls were already filtered for tumor specificity, a lack of support in the normal is expected. However support that appears in the normal despite filtering indicates that the variant may be germline. This is seen in the deletion in chr2 (60.56 Mb), where 8 split reads are seen in the tumor sample, but 10 split reads are reported in the normal. With the purity being about 0.30, a heterozygous event in all tumor cells at a diploid site had an allele fraction of ~0.15. 

| Event | Caller | Tumor (pairs / split) | Normal (pairs / split) | Class |
| --- | --- | --- | --- | --- |
| Inversion-type, chr1:25.28–25.41 Mb | Manta; DELLY | 7 / – ; 8 / 0 | 0 / – ; 0 / 0 | Candidate |
| t(1;9) | Manta | 6 / – | 0 / – | Candidate |
| t(3;19) | Manta | 3 / 5 | 0 / 0 | Candidate |
| t(7;16) | Manta | 5 / – | 0 / – | Candidate |
| t(8;12) | Manta | 4 / 5 | 0 / 0 | Candidate |
| Deletion 96 kb, chr1:227.89 Mb | DELLY | 2 / 5 | 0 / 0 | Candidate |
| Deletion 113 bp, chr2:117.98 Mb | DELLY | 0 / 6 | 0 / 0 | Candidate |
| Deletion 641 bp, chr9:109.52 Mb | DELLY | 5 / 0 | 0 / 0 | Candidate |
| Inversion 1.95 Mb, chr9:83.89 Mb | DELLY | 9 / 0 | 0 / 0 | Uncertain |
| Duplication 87 bp, chr1:56.72 Mb | Manta | 4 / 6 | 0 / 2 | Uncertain |
| Duplication 54 bp, chr2:240.04 Mb | Manta | 4 / 1 | 0 / 0 | Weak |
| Deletion 55 bp, chr2:60.56 Mb | Manta | 0 / 8 | 0 / 10 | Likely germline |
| Deletion 326 bp, chr18:75.86 Mb | DELLY | 0 / 11 | 3 / 0 | Likely germline |
| Junction, chr9:65.29–65.74 Mb | Manta | 7 / – | 0 / – | Likely artefact |
| chr9:42001 to chr12 alt contig | Manta | 6 / – | 0 / – | Likely artefact |
| chr22 to chr21 | DELLY | 11 / 0 | 0 / 0 | Likely artefact |
| chr4 random contig to chr21 | DELLY | 3 / 0 | 0 / 0 | Likely artefact |

**Table 2.** Variant-supporting read pairs and split reads (caller reported counts). A dash means no split-read count was reported. The class is determined by combining tumor support, normal support and genomic context. They are not official thresholds but are informed judgements. There are 8 candidate events, 2 uncertain, 1 weak, 2 likely germline and 4 likely artefacts.

### 2.3 Visual validation

Five candidate events were checked visually with Wally with discordant pairs coloured. The tumor sample (AD2881) is placed above while the normal sample (AD2882) is below. Read pairs linking the two breakpoints were counted with samtools and only reads at the first breakpoint with a MAPQ ≥ 20 were included. However, the mapping quality of their mates was not checked.

| Candidate | Linking pairs, tumor / normal | Verdict |
| --- | --- | --- |
| chr1 inversion-type junction | 7 / 0 | Moderate support |
| t(8;12) | 6 / 0 | Moderate support |
| t(3;19) | 5 / 0 | Moderate support |
| chr1 deletion, 96 kb | not counted (DELLY: 2 / 0) | Weak support |
| chr9 inversion, 1.95 Mb | 10 / 1 | Uncertain |

**Table 3.** Read-level review of the 5 candidates that were inspected (counts from samtools)

**chr1 inversion-type junction**

In the tumor, discordant read pairs cluster at both breakpoints (at around 25,283,660 and 25,409,849) and no such comparable cluster is seen in the normal. Tumor-specific rearrangement is supported by seven read pairs that link the two positions in the tumor, with all seven seen in the reverse strand. A simple inversion should also give a second junction supported by forward-strand pairs, but this was not seen. This helps in describing the event to be an inversion-type junction. The breakpoints lie in the region that contains the similar genes RHD and RHCE. Additionally, a coverage gap is present in both samples next to the second breakpoint.

![Figure 1](plots/chr1_25409350_25410350.png)

**Figure 1.** Reads at both breakpoints of the chr1 inversion-type junction, tumor above and normal below.

**chr1 deletion, 96 kb**

In the tumor sample, a few reads at the breakpoints appear to be discordant, while none of these are seen in the normal. Coverage between the breakpoints show no visible drop. This is a weakly supported candidate, since there are only 2 variant pairs and 5 split reads reported by DELLY. The deletion may only be present in a small fraction of the cells.

![Figure 2](plots/chr1_227989642_227990642.png)

**Figure 2.** Reads at both breakpoints of the 96 kb deletion on chr1, tumor above and normal below.

**chr9 inversion, 1.95 Mb**

Same-strand read pairs are enriched in the tumor at both breakpoints; there are 10 linking pairs in the tumor sample as opposed to 1 in the normal. However, there are no split reads that can be used to locate the junction precisely. Both samples also have the same mismatch patterns at the right breakpoint, indicating that reads from simialr sequence elsewhere in the genome map may exist. Hence, the class given to this call is “uncertain”.

![Figure 3](plots/chr9_85841488_85842488.png)

**Figure 3.** Reads at both breakpoints of the 1.95 Mb inversion call on chr9, tumor above and normal below.

**Translocations t(8;12) and t(3;19)**

In the tumor, Manta reported both translocations with split reads, while none is seen in the normal. The discordant reads are few and hard to distinguish among the many normal pairs in the plots, so the evidence rests mainly on these counts. Both candidates hence have moderate support.

![Figure 4](plots/chr12_16754320_16755320.png)

**Figure 4.** Reads at both breakpoints of t(8;12), tumor above and normal below.

![Figure 5](plots/chr19_4512071_4513071.png)

**Figure 5.** Reads at both breakpoints of t(3;19), tumor above and normal below.

### 2.4 Copy number and purity

FACETS (cval = 150) estimated a purity value of 0.3, indicating that roughly 30% of the sampled cells are tumor cells. The ploidy estimated was 2.15, and since its close to 2, most of the genome has the normal two copies.

| Region | Total / minor copy number | Cell fraction |
| --- | --- | --- |
| 8q, about 48–84 Mb | 4 / 2 | 0.13–0.25 |
| 8q, about 85–145 Mb | 3 / 1 | 0.15 |
| 9q (and a small part of 9p) | 3 / 1 | 0.15–0.17 |
| 17p, 0.6–26.8 Mb | 3 / 1 | 0.30 |
| 11q, parts | 3 / 1 | 0.15–0.17 |
| 12p, 16.8–18.6 Mb (focal) | 4 / 1 | 0.30 |

**Table 4.** Main copy-number gains. X chromosome calls are not interpreted.

**Comparison with the SV calls:**

The chr1 inversion breakpoints and the 96 kb deletion lie in diploid segments. No copy-number change is expected in a balanced rearrangement, and since the deletion shows none, it may be present in only some of the cells. Both the chr9 inversion breakpoints are in the same gained segment with no copy-number change at either end. The FACETS segment boundaries lies near both the t(3;19) breakpoints and about 12 kb from the chr12 breakpoint in t(8;12). However, the proximity is suggestive but does not validate either event.

![Figure 6](plots/facets_cval150.png)

**Figure 6.** FACETS genome-wide profile.

### 2.5 Clonality

Pyclone-VI was run on 3548 somatic SNVs from the tumor, with FACETS purity and copy number. All SNVs fell into one cluster, with a cancer cell fraction (CCF) of 0.72. This has a mean assignment probability of 0.87. No separate subclones were resolved from the sample

![Figure 7](plots/clonality_overview.png)

**Figure 7.** Clonality overview.

## 3. Critical evaluation

### 3.1 Confidence in the calls

Only one out of the 17 events was supported by both callers. While some difference is expected because the tools cluster and filter evidence differently, most candidates thus rest on a single method. The chr1 inversion had support from both callers, but only one of its two junctions expected for a simple inversion. It was also present near similar genes (RHD and RHCE), where reads could have been misplaced. t(8;12) and t(3;19) were reported by Manta alone and had both read pairs and split pairs. Support was low throughout, with candidates having at most 8 variant pairs or 6 split reads, indicating that even a handful of misaligned reads could alter the classification. Another reader could reasonably rank borderline calls differently, as the classes rest on judgement instead of fixed thresholds.

### 3.2 Possible false positives

There are many scenarios that could lead to false positives. Calls involving alt or random contigs could arise because the reads were assigned to the wrong copy of a similar sequence. A PASS flag does not establish whether a call is real or somatic, and some PASS called showed support in normal or unreliable regions. The chr9 inversion in particular showed that a high read count is not enough, since it had 10 linking pairs in the tumor but no split reads. It also had mismatch patterns that it shared with the normal, along with an unexpectedly high allele fraction. Additionally, very small events were closer to the lower size limit of this analysis and were harder to distinguish from alignment errors.

### 3.3 Possible false negatives

Most sampled DNA in this project came from non-tumor cells, since the purity was only ~0.30. So, events present in only tumor cells may have produced too few reads to be called reliably. Additionally, the normal tissue in this case was the adjacent tissue, so a somatic SV present there at low level could have been discarded as germline. Adding to this, the low number of calls could have reflected tumor biology, strict filtering or limited sensitivity. The data cannot seperate these explanations.

### 3.4 Copy number and clonality

The clonal purity of 0.30 was uncertain, since it matched a default value that FACETS may have reported if the copy-number signal was weak. The cancer cell fraction and the expected allele fractions both depended on this value and hence should be interpreted with caution. Additionally, copy number gave no direct support for any candidate, and since it cannot test balanced events, it could have missed small or rare deletions. Also a single PyClone VI cluster did not show that the tumor is monoclonal, because the low purity had limited power in separating subclones. The CCF value of 0.72 being lesses than 1.0 suggested that the purity could be overestimated, or that false-positive variants are included, or could be an indication of both.

### 3.5 Limitations and further work

Working with long reads would help in resolving the RHD/RHCE region and PCR performed across the breakpoints with Sanger sequencing would test individual junctions. Using a third caller, like GRIDSS, would help in prioritising calls, but agreement between the callers would not replace validation. Rare events can be better detected with tumor samples of a higher purity and analysing a blood sample as the normal would further help in avoiding the problem of tumor-like alterations in adjacent tissue.

## 4. Conclusion

Somatic SVs from WGS sample of a tongue tumor and its adjacent normal tissue were called using Manta and DELLY. There were 25 PASS records, that represented 17 distinct events, only one of which were shared among both callers. Several of these calls appeared to be germline variants or artefacts, after checking read support and genomic context. 

The strongest candidates were two translocation events (t(8;12) and t(3;19)) and the chr1 inversion-type junction. Each had linking read pairs in the tumor that were not present in the normal. However each had a limitation: the chr1 inversion was present in a region where reads are easily misplaced and the translocation events were detected only by one called (Manta). 

FACETS estimated a ploidy of 2.15 and a purity of 0.30 and Pyclone-VI resolved a single mutation cluster, that does not rule out subclones. The low purity value may explain the low read support. 

All in all, the analysis identified a small list of possible somatic SVs but none can be considered to be confirmed yet. Further analysis should prioritise validating the three strongest candidates, and then perform deeper sequencing of a sample with more tumor cells. This could help in clarifying uncertain calls and reveal events that might have been missed here.

## 5. Methods and Code

### 5.1 Tools used

| Step | Tool | Key settings |
| --- | --- | --- |
| SV calling | Manta 1.6.0 | somatic mode, WGS, 6 cores |
| SV calling | DELLY (`sr`) | tumor and normal jointly, then `filter -f somatic` |
| Filtering and comparison | bcftools, bedtools | `FILTER=PASS`; 50% reciprocal overlap for deletions |
| Read-level plots | Wally | `region -p -s 2` on the full BAM files, both breakpoints |
| Linking pairs | samtools | MAPQ ≥ 20 |
| Copy number | FACETS | `cval = 150` |
| Clonality | PyClone-VI | `-c 40 -d beta-binomial -r 10`; purity and copy number from FACETS |

**Reference:** `Homo_sapiens_assembly38.fasta` (GATK bundle, 3366 contigs, matching the BAM header). Jobs ran under SLURM, with 6 cores and 48 GB for the callers

### 5.2 Code

The code was run on the IBU cluster, with SLURM and apptainer containers. The class reservation was used for most of the scripts. All the scripts, along with any accompanying bash scripts for running on the cluster, can be found in the Github repo: https://github.com/pranimiya1521/cancer_genomics_variant_analysis/blob/main/report.md

### Copying data from course cluster (`01_copy_data.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=copy_data
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --account=class-407009-ws-2026
#SBATCH --output=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.out
#SBATCH --error=/data/users/pkunjal/cancer_genomics/2_structural_variants/logs/%x_%j.err

# using a slurm job to run this coz cp -r took too long

SRC=/data/courses/cancergenomics/2026
DST=/data/users/pkunjal/cancer_genomics/2_structural_variants/data
rsync -av --progress $SRC/bam $SRC/containers $SRC/facets $DST/
```

### Input check (`02_check.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=check
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --account=class-407009-ws-2026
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
```

### Manta (`03_run_manta.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=manta
#SBATCH --partition=pibu_el8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=6
#SBATCH --mem=48G
#SBATCH --time=03:00:00
#SBATCH --account=class-407009-ws-2026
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
```

### DELLY (`04_run_delly.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=delly
#SBATCH --partition=pibu_el8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=6
#SBATCH --mem=48G
#SBATCH --time=04:00:00
#SBATCH --account=class-407009-ws-2026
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
```

### Summary and comparison (`05_run_summary_compare.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=compare
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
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
```

### Read support

```bash
find . -name '*.somatic.pass.vcf.gz' -exec zcat -f {} + | grep -v '^##'
```

### Extracting regions of interest (`06_extract_regions.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=extract
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --account=class-407009-ws-2026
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
```

### Initial Wally plots (`07_run_wally.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=wally
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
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
```

### Final read plots and linking pairs (example: t(8;12))

Ran interactively on a compute node, from the `plots` folder.

```bash
C=/data/courses/cancergenomics/2026

# Both breakpoints side by side, discordant pairs coloured
apptainer exec --bind /data $C/containers/wally.sif wally region -p -s 2 -x 2048 -y 2048 \
  -r chr8:49041032-49042032,chr12:16754320-16755320 \
  -g $C/references/Homo_sapiens_assembly38.fasta \
  $C/bam/AD2881.recal.bam $C/bam/AD2882.recal.bam

# Count pairs linking the two breakpoints
module load SAMtools
for s in AD2881 AD2882; do
  n=$(samtools view -q 20 $C/bam/$s.recal.bam chr8:49040900-49042100 |
      awk '$7=="chr12" && $8>16753800 && $8<16755800' | wc -l)
  echo "$s linking pairs: $n"
done
```

### FACETS (`08_facets.r`)

```r
library(facets)
set.seed(1234)

out <- "/data/users/pkunjal/cancer_genomics/2_structural_variants/facets"
dir.create(out, showWarnings = FALSE, recursive = TRUE)

rcmat <- readSnpMatrix("/data/courses/cancergenomics/2026/facets/AD2881__AD2882.snp_pileup.gz")
xx    <- preProcSample(rcmat)           # default settings
oo    <- procSample(xx, cval = 150)     # higher cval = fewer, longer segments
fit   <- emcncf(oo)

cat("Purity:", fit$purity, "\nPloidy:", fit$ploidy, "\n")

pdf(file.path(out, "facets_cval150.pdf"), width = 10, height = 12)
plotSample(x = oo, emfit = fit)
dev.off()

write.table(fit$cncf, file.path(out, "facets_segments.tsv"),
            sep = "\t", quote = FALSE, row.names = FALSE)
saveRDS(list(oo = oo, fit = fit), file.path(out, "facets_fit.rds"))
```

### Clonality preparation(`10_clonality_prep.sh`)

```bash
#!/bin/bash
#SBATCH --job-name=clon_prep
#SBATCH --partition=pibu_el8
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=class-407009-ws-2026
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
```

### Building Pyclone-VI input (`11_build_pyclone_input.py`)

```python
import pandas as pd

W = "/data/users/pkunjal/cancer_genomics/2_structural_variants"
PURITY = 0.3          

snv = pd.read_csv(f"{W}/clonality/snv_counts.tsv", sep="\t",
                  names=["chrom", "pos", "ref", "alt", "ref_counts", "alt_counts"])
seg = pd.read_csv(f"{W}/facets/facets_segments.tsv", sep="\t")

norm = lambda c: str(c).replace("chr", "")       # FACETS may use 1,2,X instead of chr1...
snv["c"] = snv["chrom"].map(norm)
seg["c"] = seg["chrom"].map(norm)

rows = []
for _, s in snv.iterrows():
    hit = seg[(seg["c"] == s["c"]) & (seg["start"] <= s["pos"]) & (seg["end"] >= s["pos"])]
    if hit.empty:
        continue
    h = hit.iloc[0]
    if pd.isna(h["tcn.em"]) or pd.isna(h["lcn.em"]):
        continue                                   # skip segments without a clear CN call
    minor = int(h["lcn.em"]); major = int(h["tcn.em"]) - minor
    if major + minor == 0:
        continue                                   # homozygous deletion: no usable mutation
    rows.append({
        "mutation_id": f'{s["chrom"]}:{s["pos"]}:{s["ref"]}>{s["alt"]}',
        "sample_id": "AD2881",
        "ref_counts": s["ref_counts"], "alt_counts": s["alt_counts"],
        "major_cn": major, "minor_cn": minor,
        "normal_cn": 2, "tumour_content": PURITY,
    })

out = pd.DataFrame(rows)
out.to_csv(f"{W}/clonality/pyclone_input.tsv", sep="\t", index=False)
print(len(snv), "SNVs ->", len(out), "with usable copy number")
```

### Clonality plots (`13_python_plots.py`)

```python
import pandas as pd, matplotlib.pyplot as plt

D = "/data/users/pkunjal/cancer_genomics/2_structural_variants/clonality"
inp = pd.read_csv(f"{D}/pyclone_input.tsv", sep="\t")
res = pd.read_csv(f"{D}/pyclone_results.tsv", sep="\t")

inp["vaf"] = inp.alt_counts / (inp.alt_counts + inp.ref_counts)
fig, ax = plt.subplots(1, 2, figsize=(11, 4))
ax[0].hist(inp.vaf, bins=40); ax[0].set_xlabel("raw VAF"); ax[0].set_ylabel("# SNVs")
print(res.groupby("cluster_id").size())             # mutations per cluster
print(res.groupby("cluster_id").mean(numeric_only=True))   # cluster CCF (check column names in your file)
# second panel: cluster sizes
res.groupby("cluster_id").size().plot.bar(ax=ax[1]); ax[1].set_ylabel("# SNVs")
plt.tight_layout(); plt.savefig(f"{D}/clonality_overview.png", dpi=200)
```

## 6. References

1. Chen, X., Schulz-Trieglaff, O., Shaw, R., Barnes, B., Schlesinger, F., Källberg, M., Cox, A. J., Kruglyak, S. and Saunders, C. T. (2016). Manta: rapid detection of structural variants and indels for germline and cancer sequencing applications. *Bioinformatics*, 32(8), 1220–1222. https://doi.org/10.1093/bioinformatics/btv710
2. Rausch, T., Zichner, T., Schlattl, A., Stütz, A. M., Benes, V. and Korbel, J. O. (2012). DELLY: structural variant discovery by integrated paired-end and split-read analysis. *Bioinformatics*, 28(18), i333–i339. https://doi.org/10.1093/bioinformatics/bts378
3. Shen, R. and Seshan, V. E. (2016). FACETS: allele-specific copy number and clonal heterogeneity analysis tool for high-throughput DNA sequencing. *Nucleic Acids Research*, 44(16), e131. https://doi.org/10.1093/nar/gkw520
4. Gillis, S. and Roth, A. (2020). PyClone-VI: scalable inference of clonal population structures using whole genome data. *BMC Bioinformatics*, 21, 571. https://doi.org/10.1186/s12859-020-03919-2
5. Danecek, P., Bonfield, J. K., Liddle, J., et al. (2021). Twelve years of SAMtools and BCFtools. *GigaScience*, 10(2), giab008. https://doi.org/10.1093/gigascience/giab008
6. Quinlan, A. R. and Hall, I. M. (2010). BEDTools: a flexible suite of utilities for comparing genomic features. *Bioinformatics*, 26(6), 841–842. https://doi.org/10.1093/bioinformatics/btq033
7. Rausch, T. Wally: visualisation of aligned sequencing reads and contigs. https://github.com/tobiasrausch/wally
8. Chouvardas, P. (2026). Cancer Genomics, course lecture slides, WS 2026.