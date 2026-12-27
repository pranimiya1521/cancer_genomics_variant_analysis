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