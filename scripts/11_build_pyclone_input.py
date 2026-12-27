import pandas as pd

W = "/data/users/pkunjal/cancer_genomics/2_structural_variants"
PURITY = 0.3          # TODO: purity from the FACETS log (fit$purity)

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