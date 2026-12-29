rscript <- file.path(R.home("bin"), "Rscript")
run <- function(file) {
  system2(rscript, c("maf_summary.R", file), stdout = FALSE, stderr = FALSE)
}
header <- "Hugo_Symbol\tTumor_Sample_Barcode\tVariant_Classification"

# 1. The sample file works (0 means success)
stopifnot(run("data/sample.maf") == 0)
cat("Test 1 passed\n")

# 2. A missing file fails
stopifnot(run("nothing.maf") != 0)
cat("Test 2 passed\n")

# 3. Missing columns fail
writeLines(c("Hugo_Symbol", "TP53"), "data/bad.maf")
stopifnot(run("data/bad.maf") != 0)
cat("Test 3 passed\n")

# 4. A file with no mutations fails
writeLines(header, "data/empty.maf")
stopifnot(run("data/empty.maf") != 0)
cat("Test 4 passed\n")

# 5. Two mutations in one patient count as one patient
row <- "TP53\tP1\tMissense_Mutation"
writeLines(c(header, row, row), "data/twice.maf")
stopifnot(run("data/twice.maf") == 0)
stopifnot(read.csv("gene_summary.csv")$Freq == 1)
cat("Test 5 passed\n")
