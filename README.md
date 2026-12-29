# MAF mutation summary

Summarises a MAF file: patients per gene, mutation types and a summary plot.

**Version:** 0.1.0
**Tool:** R, maftools  2.26.0, Bioconductor 3.22

## Takes and gives
| | File | Contents |
|---|---|---|
| Input | MAF (.maf or .maf.gz) | needs Hugo_Symbol, Tumor_Sample_Barcode, Variant_Classification |
| Output | gene_summary.csv | patients with a mutation in each gene |
| Output | variant_types.csv | mutations of each type |
| Output | summary.png | maftools summary plot |

## Run
Run these in the project folder (Windows Command Prompt syntax):

```
docker build -t maf-summary .
docker run --rm -v "%cd%:/work" maf-summary data/sample.maf
```

With R and maftools installed: `Rscript maf_summary.R data/sample.maf`

Run without a file, it uses the maftools example data.

## Tests
`Rscript tests.R` runs 5 tests: valid file, missing file, missing columns, empty file and repeated mutation. Run locally on Windows with R 4.5.2.

## Sample data
`data/sample.maf` is the first 50 rows of the TCGA LAML file bundled with maftools.

## Limitations
- The CSV files include silent mutations; the plot leaves them out by default.
- The plot may be skipped if the file lacks other standard MAF columns.
- Each run overwrites earlier outputs.
- For research and learning, not clinical use.

## Sources and AI use
Library: https://github.com/PoisonAlien/maftools
I used Claude (AI), which provided the code, this README draft and step-by-step explanations. I ran and tested it myself.