#!/bin/bash
#SBATCH --job-name="qiime_classify_ncbi"
#SBATCH --cpus-per-task=8
#SBATCH --mem=128G

mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy/naivebayes_ncbi_genbank"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy/naivebayes_ncbi_genbank"
cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/04_vsearch"

#already ran the below successfully so not needed
#qiime rescript get-ncbi-data \
 #   --p-query 'Fungi[ORGN] AND (ITS OR "Internal Transcribed Spacer" OR "ITS1" OR "ITS2") NOT environmental sample[Title] NOT uncultured[Title]' \
  #  --p-n-jobs 5 \
   # --o-sequences "${output_databases}/ncbi-genbank-unfiltered.qza" \
   # --o-taxonomy "${output_databases}/ncbi-genbank-taxonomy-unfiltered.qza"

#qiime feature-classifier fit-classifier-naive-bayes \
#  --i-reference-reads "${output_databases}/ncbi-genbank-unfiltered.qza" \
#  --p-classify--chunk-size 2000 \
#  --p-feat-ext--n-features 4096 \
#  --i-reference-taxonomy "${output_databases}/ncbi-genbank-taxonomy-unfiltered.qza" \
#  --o-classifier "${output_path}/ncbi_classifier_its_genbank.qza"

classifier="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_qiime/ncbi_genbank/ncbi_classifier_its_genbank.qza"
input_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV"
rep_seqs="${input_data}/03_qiime_denoised/rep-seqs_nontrimmed.qza"
classification="${input_data}/05_taxonomy/taxonomy_ncbi_naivebayes_nontrimmed.qza"
tax_visualization="${input_data}/05_taxonomy/taxonomy_ncbi_naivebayes_nontrimmed.qzv"

qiime feature-classifier classify-sklearn \
  --i-classifier "${classifier}" \
  --i-reads "${rep_seqs}" \
  --o-classification "${classification}"

qiime metadata tabulate \
  --m-input-file "${classification}" \
  --o-visualization "${classification/.qza/.qzv}"

qiime tools export \
  --input-path "${classification}" \
  --output-path "${output_path}/exported_taxonomy_ncbi_genbank"
