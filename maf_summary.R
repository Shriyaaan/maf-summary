args <- commandArgs(trailingOnly = TRUE)

if (length(args) == 0) {
  f <- system.file("extdata", "tcga_laml.maf.gz", package = "maftools")
} else {
  f <- args[1]
}


if (!file.exists(f)) {
  stop("File not found: ", f, call. = FALSE)
}

x <- read.delim(f, comment.char = "#")

needed <- c("Hugo_Symbol", "Tumor_Sample_Barcode", "Variant_Classification")
missing <- setdiff(needed, names(x))

if (length(missing) > 0) {
  stop("Missing columns: ", paste(missing, collapse = ", "), call. = FALSE)
}

if (nrow(x) == 0) {
  stop("The file has no mutations.", call. = FALSE)
}

# Patients per gene
pairs <- unique(x[, c("Hugo_Symbol", "Tumor_Sample_Barcode")])
genes <- sort(table(pairs$Hugo_Symbol), decreasing = TRUE)

# Mutation types
types <- sort(table(x$Variant_Classification), decreasing = TRUE)

# Save both as files
write.csv(as.data.frame(genes), "gene_summary.csv", row.names = FALSE)
write.csv(as.data.frame(types), "variant_types.csv", row.names = FALSE)

# Summary plot using maftools
suppressPackageStartupMessages(library(maftools))
png("summary.png", width = 1200, height = 900, res = 120)
tryCatch(
  plotmafSummary(read.maf(f, verbose = FALSE)),
  error = function(e) message("Plot skipped: ", conditionMessage(e))
)
invisible(dev.off())

cat("Done! Summaries saved.\n")
