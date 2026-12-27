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