# Somatic structural variant analysis

Analysis of WGS data from a tongue tumor (AD2881) and matched adjacent normal (AD2882), aligned to hg38. Cancer Genomics course, HS 2026.

## Tools
Manta, DELLY, BCFtools, BEDTools, SAMtools, Wally, FACETS, PyClone-VI

## Scripts
The scripts in `scripts/` are numbered in the order of the workflow:

- `01`-`02`: copy and check input data
- `03`-`05`: SV calling and caller comparison
- `06`-`07`: region extraction and read-level plots
- `08`-`09`: copy number and purity (FACETS)
- `10`-`13`: clonality (PyClone-VI) and plots

## Note
Scripts were written for the IBU cluster (SLURM, Apptainer), so paths need to be adjusted elsewhere. No data is included.
