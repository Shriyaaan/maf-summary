# R 4.5 with Bioconductor already set up
FROM bioconductor/bioconductor_docker:RELEASE_3_22

# Install maftools
RUN R -e "BiocManager::install('maftools', ask = FALSE, update = FALSE)"

# Copy your tool in
COPY maf_summary.R /tool/maf_summary.R

# Input and output files go here
WORKDIR /work

ENTRYPOINT ["Rscript", "/tool/maf_summary.R"] 